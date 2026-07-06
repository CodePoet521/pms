<template>
  <div>
    <el-dialog center :title="title" v-if="open" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">
        <el-form-item label="业主ID" prop="feeUserId">
          <el-input v-model="form.feeUserId" style="width: 80%" disabled placeholder="请输入客户ID"/>
          <el-button type="primary" style="margin-left: 10px" @click="selectOwner">选 择</el-button>
        </el-form-item>
        <el-form-item label="业主姓名" prop="feeUserName">
          <el-input v-model="form.feeUserName" disabled placeholder="请输入客户姓名"/>
        </el-form-item>
        <el-form-item label="退款方式" prop="payType">
          <el-select v-model="form.payType" style="width: 100%" placeholder="请选择退款方式">
            <el-option
              v-for="dict in dict.type.fee_method_options"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="剩余预存款">
            <div style="font-size: 2em;font-weight: bold">￥ {{account.amt}} RMB</div>
        </el-form-item>
        <el-form-item label="退还金额" prop="amt">
          <el-input v-model="form.amt"  placeholder="请输入退还金额"/>
        </el-form-item>
        <el-form-item label="退还备注" prop="remark">
          <el-input v-model="form.remark"  placeholder="请输入退还备注"/>
        </el-form-item>
      </el-form>

      <div slot="footer" class="dialog-footer">
        <el-button type="primary" :disabled="btnDisable" @click="submitForm">确 定</el-button>
        <el-button @click="open=false">取 消</el-button>
      </div>
    </el-dialog>

    <!--选择业主组件-->
    <select-box ref="selectOwner" v-if="showSelectOwner" @select="select"></select-box>

  </div>
</template>

<script>
import {getPayPrestoreAccountByUserOwnerId, addPrestoreRefund, confirmRefund} from "@/api/pay/prestore";
import SelectBox from "@/views/owner/user/selectBox";

export default {
  name: "PrestoreRefund",
  components: {SelectBox},
  dicts: ['fee_method_options'],
  data() {
    return {
      // 是否显示弹出层
      open: false,
      // 表单参数
      form: {
        feeUserId: undefined,
        feeUserName: undefined,
        payType: undefined
      },
      // 表单校验
      rules: {
        feeUserName: [
          { required: true, message: "业主姓名不能为空", trigger: "blur" }
        ],
        payType: [
          { required: true, message: "退费方式不能为空", trigger: "blur" }
        ],
        amt:[
          { required: true, message: "退费金额不能为空", trigger: "blur" }
        ],
        remark:[
          { required: true, message: "退费备注不能为空", trigger: "blur" }
        ]
      },
      title: "",
      //账户信息
      account:{
        amt:0
      },
      //是否显示么选择业主
      showSelectOwner: false,
      //确定按钮是否可以点击
      btnDisable:true
    }
  },

  methods: {
    init(row) {
      this.open = true
      this.title = "业主费用退还"
      this.form={
        feeUserId: undefined,
        feeUserName: undefined,
        payType: undefined,
        amt:undefined
      }
      this.account={amt: 0};
      if(row){
        this.form.feeUserId=row.feeUserId
        this.form.feeUserName=row.feeUserName
        //查询账号余额
        this.select({id:row.feeUserId,username:row.feeUserName})
      }
    },
    //选择业主
    selectOwner() {
      this.showSelectOwner = true;
      this.$nextTick(() => {
        this.$refs.selectOwner.init();
      });
    },
    //选择之后的回调
    select(data) {
      this.form.feeUserId = data.id;
      this.form.feeUserName = data.username;
      getPayPrestoreAccountByUserOwnerId(this.form.feeUserId).then(res=>{
        if(res.data&&res.data.amt>0){
          this.btnDisable=false;
          this.account=res.data
        }else{
          this.btnDisable=true;
          this.account.amt=0;
        }
      }).catch(error=>{
        this.btnDisable=true;
        this.account.amt=0;
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if(isNaN(this.form.amt)){
            this.$modal.msgError("退费金额只能是数字");
            return;
          }
          if(this.form.amt>this.account.amt){
            this.$modal.msgError("退费金额不能大于预存金额");
            return;
          }
          addPrestoreRefund(this.form).then(response => {
            this.$modal.confirm(`是否确认【${this.form.feeUserName}】退费？`).then(function() {
              return confirmRefund(response.data.id);
            }).then(() => {
              this.$modal.msgSuccess("确认成功");
              this.open = false;
              this.$emit("after");
            }).catch(() => {
              this.open = false;
              this.$emit("after");
              this.$modal.msgWarning("已取消确认，可以到交易记录里面去【确认退费】");
            });

          });
        }
      });
    },
  }

}
</script>

<style scoped>

</style>
