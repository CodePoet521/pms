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
        <el-form-item label="发生金额" prop="amt">
          <el-input v-model="form.amt" placeholder="请输入发生金额"/>
        </el-form-item>
        <el-form-item label="付款方式" prop="payType">
          <el-select v-model="form.payType" style="width: 100%" placeholder="请选择付款方式">
            <el-option
              v-for="dict in dict.type.fee_method_options"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" placeholder="请输入备注"/>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="open=false">取 消</el-button>
      </div>
    </el-dialog>
    <!--选择业主组件-->
    <select-box ref="selectOwner" v-if="showSelectOwner" @select="select"></select-box>
  </div>
</template>

<script>
import {addPrestorePay, confirmPay} from "@/api/pay/prestore";
import SelectBox from "@/views/owner/user/selectBox";

export default {
  name: "addPrestore",
  components: {SelectBox},
  dicts: [ 'fee_method_options'],
  data() {
    return {
      // 是否显示弹出层
      open: false,
      // 表单参数
      form: {
        feeUserId: undefined,
        feeUserName: undefined,
        amt: undefined,
        payType: undefined,
        remark: undefined
      },
      // 表单校验
      rules: {
        feeUserName: [
          { required: true, message: "业主姓名不能为空", trigger: "blur" }
        ],
        payType: [
          { required: true, message: "支付方式不能为空", trigger: "blur" }
        ],
        amt: [
          { required: true, message: "预存金额不能为空", trigger: "blur" }
        ]
      },
      title: "",
      //是否显示选择业主
      showSelectOwner: false
    }
  },
  created() {
  },
  methods: {
    init(row) {
      this.open = true
      this.title = "业主费用预存"
      this.form={
        feeUserId: undefined,
        feeUserName: undefined,
        amt: undefined,
        payType: undefined,
        remark: undefined
      }
      if(row){
        this.form.feeUserId=row.feeUserId
        this.form.feeUserName=row.feeUserName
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
      console.log(data)
      this.form.feeUserId = data.id;
      this.form.feeUserName = data.username;
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          addPrestorePay(this.form).then(response => {
            this.$modal.confirm(`是否确认【${this.form.feeUserName}】收费？`).then(function() {
              return confirmPay(response.data.id);
            }).then(() => {
              this.$modal.msgSuccess("确认成功");
              this.open = false;
              this.$emit("after");
            }).catch(() => {
              this.open = false;
              this.$emit("after");
              this.$modal.msgWarning("已取消确认，可以到交易记录里面去【确认】");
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
