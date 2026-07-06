<template>
  <div class="app-container">
    <!--查询条件开始-->
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="报修单号" prop="no">
        <el-input
          v-model="queryParams.no"
          placeholder="请输入报修单号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="报修电话" prop="applyPhone">
        <el-input
          v-model="queryParams.applyPhone"
          placeholder="请输入报修电话"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="分类" prop="applyCategory">
        <el-select v-model="queryParams.applyCategory" placeholder="请选择分类" clearable>
          <el-option
            v-for="dict in dict.type.repair_category"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="商户编号" prop="applyHouse">
        <el-input
          v-model="queryParams.applyHouse"
          placeholder="请输入商户编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工单状态" prop="repairState">
        <el-select v-model="queryParams.repairState" placeholder="请选择工单状态" clearable>
          <el-option
            v-for="dict in dict.type.repair_state"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="回访状态" prop="returnState">
        <el-select v-model="queryParams.returnState" placeholder="请选择回访状态" clearable>
          <el-option
            v-for="dict in dict.type.return_state"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="数据来源" prop="client">
        <el-select v-model="queryParams.client" placeholder="请选择数据来源" clearable>
          <el-option
            v-for="dict in dict.type.flow_client"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>
    <!--查询条件结束-->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['oa:repair:add']"
        >新增报修
        </el-button>
        <el-button
          type="warning"
          icon="el-icon-right"
          size="mini"
          v-if="currentRow.repairState!=undefined&&currentRow.repairState=='apply'"
          @click="handleApply"
        >受理工单
        </el-button>
        <el-button
          type="danger"
          icon="el-icon-right"
          size="mini"
          v-if="currentRow.repairState!=undefined&&currentRow.repairState=='unconfirmed'"
          @click="handleConfirm"
        >现场确认
        </el-button>
        <el-button
          type="success"
          icon="el-icon-right"
          size="mini"
          v-if="currentRow.repairState!=undefined&&currentRow.repairState=='repairing'"
          @click="handleRepair"
        >维修确认
        </el-button>
        <el-button
          type="warning"
          icon="el-icon-right"
          size="mini"
          v-if="currentRow.repairState!=undefined&&currentRow.repairState=='score'"
          @click="handleScore"
        >客户评价
        </el-button>
        <el-button
          type="danger"
          icon="el-icon-s-operation"
          size="mini"
          v-if="currentRow.returnState!=undefined&&currentRow.returnState=='un_visit'"
          @click="handleVisit"
        >物业回访
        </el-button>
        <el-button
          type="warning"
          icon="el-icon-circle-close"
          size="mini"
          v-if="currentRow.repairState!=undefined&&currentRow.repairState!='complete'&&currentRow.repairState!='cancel'"
          @click="handleCancel"
        >撤销报修
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="repairList" border highlight-current-row @current-change="handleCurrentChange">
      <el-table-column label="报修单号" align="center" prop="no"/>
      <el-table-column label="报修标题" align="center" prop="title"/>
      <el-table-column label="报修电话" align="center" prop="applyPhone"/>
      <el-table-column label="报修者姓名" align="center" prop="applyName"/>
      <el-table-column label="分类" align="center" prop="applyCategory">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.repair_category" :value="scope.row.applyCategory"/>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="repairState">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.repair_state" :value="scope.row.repairState"/>
        </template>
      </el-table-column>
      <el-table-column label="商户编号" align="center" prop="applyHouse"/>
      <el-table-column label="报修时间" align="center" prop="applyTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.applyTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="数据来源" align="center" prop="client">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.flow_client" :value="scope.row.client"/>
        </template>
      </el-table-column>
      <el-table-column label="回访状态" align="center" prop="returnState">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.return_state" :value="scope.row.returnState"/>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-view"
            @click="handleView(scope.row)"
            v-hasPermi="['oa:repair:edit']"
          >查看
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改维修工单对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="数据来源" prop="client">
          <el-radio-group v-model="form.client" size="medium">
            <el-radio-button v-for="dict in dict.type.flow_client" :key="dict.id" :label="dict.value">{{
                dict.label
              }}
            </el-radio-button>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="分类" prop="applyCategory">
          <el-select v-model="form.applyCategory" style="width:100%" placeholder="请选择维修对象分类">
            <el-option
              v-for="dict in dict.type.repair_category"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="商户编号" prop="applyHouse" v-if="form.client != 'web_company'">
          <el-select v-model="form.applyHouse" style="width: 100%" filterable placeholder="请选择" @change="selectChange">
            <el-option
              v-for="item in houseList"
              :key="item.id"
              :label="item.name"
              :value="item.name+'|'+item.ownerId">
              <span style="float: left">{{ item.name }}</span>
              <span style="float: right; color: #8492a6; font-size: 13px">{{ item.stateCompany }}</span>
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="报修人员" prop="applyName" :maxlength="20">
          <el-input v-model="form.applyName" placeholder="请输入报修人员姓名"/>
        </el-form-item>
        <el-form-item label="报修电话" prop="applyPhone" :maxlength="20">
          <el-input v-model="form.applyPhone" placeholder="请输入报修电话"/>
        </el-form-item>
        <el-form-item label="预约时间" prop="appointmentTime" v-if="form.client != 'web_company'">
          <el-date-picker
            style="width:100%"
            clearable
            size="small"
            v-model="form.appointmentTime"
            type="datetime"
            value-format="yyyy-MM-dd HH:mm:ss"
            placeholder="选择预约时间"
          ></el-date-picker>
        </el-form-item>
        <el-form-item label="报修内容" prop="applyContent">
          <el-input
            v-model="form.applyContent"
            placeholder="请输入报修的内容说明"
            :maxlength="200"
            :style="{ width: '100%' }"
            true
            type="textarea"
            :rows="3"
          />
        </el-form-item>
        <el-form-item label="报修图片" prop="applyImg">
          <imageUpload v-model="form.applyImg"/>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!--打开受理工单的弹出层-->
    <el-dialog :title="title" :visible.sync="openAcceptWorkerOrder" v-if="openAcceptWorkerOrder" width="1000px"
               append-to-body>
      <repair-detail :repair-obj="currentRow" v-if="currentRow.title!=undefined"></repair-detail>
      <el-card style="margin-top: 5px">
        <el-form ref="acceptWorkerOrderForm" :model="acceptWorkerOrderForm" :rules="rules" label-width="100px">
          <el-form-item label="选择维修人" prop="repairUser">
            <el-input v-model="acceptWorkerOrderForm.repairUser" style="width: 80%" disabled placeholder="请选择维修人"/>
            <el-button type="primary" style="margin-left: 10px" @click="selectRepairUser">选 择</el-button>
          </el-form-item>
          <el-form-item label="维修人姓名" prop="repairUserName">
            <el-input v-model="acceptWorkerOrderForm.repairUserName" disabled placeholder="请选择维修人"/>
          </el-form-item>
          <el-form-item label="受理备注" prop="content">
            <el-input type="textarea" v-model="acceptWorkerOrderForm.content" placeholder="请输入受理备注"/>
          </el-form-item>
        </el-form>
      </el-card>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="handleSubmitApply">确 定</el-button>
        <el-button @click="openAcceptWorkerOrder=false">取 消</el-button>
      </div>
    </el-dialog>
    <!--选择用户的组件-->
    <select-system-user ref="selectUser" v-if="showSelectUserDialog" @select="confirmSelectUser"></select-system-user>


    <!--打开现场确认的弹出层-->
    <el-dialog :title="title" :visible.sync="openConfirmWorkerOrder" v-if="openConfirmWorkerOrder" width="1000px"
               append-to-body>
      <repair-detail :repair-obj="currentRow" v-if="currentRow.title!=undefined"></repair-detail>
      <el-card style="margin-top: 5px">
        <el-form ref="confirmWorkerOrderForm" :model="confirmWorkerOrderForm" :rules="rules" label-width="120px">
          <el-form-item label="维修材料费用" prop="repairMaterialsFee">
            <el-input v-model="confirmWorkerOrderForm.repairMaterialsFee" placeholder="请输入维修材料费用"/>
          </el-form-item>
          <el-form-item label="维修工时费用" prop="repairServiceFee">
            <el-input v-model="confirmWorkerOrderForm.repairServiceFee" placeholder="请输入维修工时费用"/>
          </el-form-item>
          <el-form-item label="确认备注" prop="content">
            <el-input type="textarea" v-model="confirmWorkerOrderForm.content" placeholder="请输入确认备注"/>
          </el-form-item>
        </el-form>
      </el-card>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="handleSubmitConfirm">确 定</el-button>
        <el-button @click="openConfirmWorkerOrder=false">取 消</el-button>
      </div>
    </el-dialog>

    <!--打开维修确认的弹出层-->
    <el-dialog :title="title" :visible.sync="openRepairWorkerOrder" v-if="openRepairWorkerOrder" width="1000px"
               append-to-body>
      <repair-detail :repair-obj="currentRow" v-if="currentRow.title!=undefined"></repair-detail>
      <el-card style="margin-top: 5px">
        <el-form ref="repairWorkerOrderForm" :model="repairWorkerOrderForm" :rules="rules" label-width="120px">
          <el-form-item label="确认备注" prop="content">
            <el-input type="textarea" v-model="repairWorkerOrderForm.content" placeholder="请输入确认备注"/>
          </el-form-item>
        </el-form>
      </el-card>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="handleSubmitRepair">确 定</el-button>
        <el-button @click="openRepairWorkerOrder=false">取 消</el-button>
      </div>
    </el-dialog>

    <!--打开客户评价的弹出层-->
    <el-dialog :title="title" :visible.sync="openScoreWorkerOrder" v-if="openScoreWorkerOrder" width="1000px"
               append-to-body>
      <repair-detail :repair-obj="currentRow" v-if="currentRow.title!=undefined"></repair-detail>
      <el-card style="margin-top: 5px">
        <el-form ref="scoreWorkerOrderForm" :model="scoreWorkerOrderForm" :rules="rules" label-width="120px">
          <el-form-item label="满意程度" prop="ownerScore">
            <el-radio-group v-model="scoreWorkerOrderForm.ownerScore" size="medium">
              <el-radio-button v-for="dict in dict.type.return_result" :key="dict.id" :label="dict.value">{{
                  dict.label
                }}
              </el-radio-button>
            </el-radio-group>
          </el-form-item>
          <el-form-item label="评价内容" prop="ownerScoreRemark">
            <el-input type="textarea" v-model="scoreWorkerOrderForm.ownerScoreRemark" placeholder="请输入评价内容"/>
          </el-form-item>
        </el-form>
      </el-card>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="handleSubmitScore">确 定</el-button>
        <el-button @click="openScoreWorkerOrder=false">取 消</el-button>
      </div>
    </el-dialog>

    <!--打开物业回访的弹出层-->
    <el-dialog :title="title" :visible.sync="openVisitWorkerOrder" v-if="openVisitWorkerOrder" width="1000px"
               append-to-body>
      <repair-detail :repair-obj="currentRow" v-if="currentRow.title!=undefined"></repair-detail>
      <el-card style="margin-top: 5px">
        <el-form ref="visitWorkerOrderForm" :model="visitWorkerOrderForm" :rules="rules" label-width="120px">
          <el-form-item label="回访结果" prop="returnResult">
            <el-radio-group v-model="visitWorkerOrderForm.returnResult" size="medium">
              <el-radio-button v-for="dict in dict.type.return_result" :key="dict.id" :label="dict.value">{{
                  dict.label
                }}
              </el-radio-button>
            </el-radio-group>
          </el-form-item>
          <el-form-item label="回访意见" prop="returnRemark">
            <el-input type="textarea" v-model="visitWorkerOrderForm.returnRemark" placeholder="请输入评价内容"/>
          </el-form-item>
        </el-form>
      </el-card>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="handleSubmitVisit">确 定</el-button>
        <el-button @click="openVisitWorkerOrder=false">取 消</el-button>
      </div>
    </el-dialog>

    <el-dialog :title="title" :visible.sync="showRepairDetail" v-if="showRepairDetail" width="1000px"
               append-to-body>
      <repair-detail :repair-obj="currentRow" v-if="currentRow.title!=undefined"></repair-detail>
      <div slot="footer" class="dialog-footer">
        <el-button @click="showRepairDetail=false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import {listRepair, addRepair, applyRepair, confirmedRepair, doRepairConfirm, doRepairScore,doRepairVisit,doCancel} from "@/api/oa/repair";
import {getAllHouses} from "@/api/asset/house";
import RepairDetail from "@/views/oa/repair/repair-detail";
import SelectSystemUser from "@/views/components/selectSystemUser/selectSystemUser"

export default {
  name: "Repair",
  components: {RepairDetail, SelectSystemUser},
  dicts: ['repair_category', 'return_state', 'flow_client', 'repair_state','return_result'],
  data() {
    return {
      // 遮罩层
      loading: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 维修工单表格数据
      repairList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        no: null,
        title: null,
        applyPhone: null,
        applyCategory: null,
        applyContent: null,
        applyHouse: null,
        repairState: null,
        returnState: null,
        client: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        client: [{required: true, message: '请选择报修数据来源', trigger: 'blur'}],
        applyHouse: [{required: true, message: '请选择商铺编号', trigger: 'blur'}],
        applyPhone: [
          {required: true, message: '报修电话不能为空', trigger: 'blur'},
          {pattern: /^1[3|4|5|6|7|8|9][0-9]\d{8}$/, message: '请输入正确的手机号码', trigger: 'blur'},
        ],
        applyName: [{required: true, message: '报修者姓名不能为空', trigger: 'blur'}],
        applyCategory: [{required: true, message: '报修分类不能为空', trigger: 'change'}],
        repairUser: [{required: true, message: '维修人员ID不能为空', trigger: 'blur'}],
        repairUserName: [{required: true, message: '维修人姓名不能为空', trigger: 'blur'}],
        repairMaterialsFee: [{required: true, message: '维修材料费用不能为空', trigger: 'blur'}],
        repairServiceFee: [{required: true, message: '维修工时费用不能为空', trigger: 'blur'}],
        content: [{required: true, message: '备注不能为空', trigger: 'blur'}],
      },
      //house列表
      houseList: [],
      //当前选中行
      currentRow: {},
      //是否打开受理工单弹出层
      openAcceptWorkerOrder: false,
      //受理表单数据
      acceptWorkerOrderForm: {},
      //是否打开选择用户的弹出层
      showSelectUserDialog: false,
      //是否打开现场确认弹出层
      openConfirmWorkerOrder: false,
      //现场确认的表单数据
      confirmWorkerOrderForm: {},
      //是否打开维修确认弹出层
      openRepairWorkerOrder: false,
      //维修确认的表单数据
      repairWorkerOrderForm: {},
      //是否打开客户评价弹出层
      openScoreWorkerOrder: false,
      //客户评价的表单数据
      scoreWorkerOrderForm: {},
      //是否打开物业回访弹出层
      openVisitWorkerOrder: false,
      //物业回访的表单数据
      visitWorkerOrderForm: {},
      //是否打开详情的弹出层
      showRepairDetail:false
    };
  },
  created() {
    this.getList();
    //加载所有house
    this.loadAllHouses();
  },
  methods: {
    //加载所有house
    loadAllHouses() {
      getAllHouses().then(res => {
        this.houseList = res.data;
      })
    },
    /** 查询维修工单列表 */
    getList() {
      this.loading = true;
      listRepair(this.queryParams).then(response => {
        this.repairList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        id: null,
        no: null,
        title: null,
        applyPhone: null,
        applyName: null,
        applyCategory: null,
        applyContent: null,
        applyHouse: null,
        applyTime: null,
        applyImg: null,
        state: null,
        client: 'web_company',
        remark: null,
      };
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.currentRow = {}
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.currentRow = {}
      this.resetForm("queryForm");
      this.handleQuery();
    },
    //单选框选中数据
    handleCurrentChange(val) {
      this.currentRow = val;
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "创建报修工单";
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          addRepair(this.form).then(response => {
            this.$modal.msgSuccess("新增成功");
            this.open = false;
            this.getList();
          });
        }
      });
    },
    /** 打开受理工单操作 */
    handleApply() {
      this.openAcceptWorkerOrder = true;
      this.title = `受理【${this.currentRow.title}】的维修工单`
    },
    /** 受理工单提交 */
    handleSubmitApply() {
      this.$refs["acceptWorkerOrderForm"].validate(valid => {
        if (valid) {
          this.acceptWorkerOrderForm.id = this.currentRow.id;
          applyRepair(this.acceptWorkerOrderForm).then(res => {
            this.$message.success("受理成功")
            this.openAcceptWorkerOrder = false;
            this.handleQuery();
          })
        }
      });
    },
    /** 打开现场确认操作 */
    handleConfirm() {
      this.openConfirmWorkerOrder = true
      this.title = `现场确认【${this.currentRow.title}】的维修工单`
    },
    /** 打开现场确认操作 */
    handleSubmitConfirm() {
      this.$refs["confirmWorkerOrderForm"].validate(valid => {
        if (valid) {
          this.confirmWorkerOrderForm.id = this.currentRow.id;
          confirmedRepair(this.confirmWorkerOrderForm).then(res => {
            this.$message.success("现场确认成功")
            this.handleQuery();
            this.openConfirmWorkerOrder = false
          })
        }
      });
    },
    /** 打开维修确认操作 */
    handleRepair() {
      this.openRepairWorkerOrder = true
      this.title = `业主确认【${this.currentRow.title}】的维修工单`
    },
    /** 维修确认操作 */
    handleSubmitRepair() {
      this.$refs["repairWorkerOrderForm"].validate(valid => {
        if (valid) {
          this.repairWorkerOrderForm.id = this.currentRow.id;
          doRepairConfirm(this.repairWorkerOrderForm).then(res => {
            this.$message.success("完成维修成功")
            this.handleQuery();
            this.openRepairWorkerOrder=false
          })
        }
      });
    },
    /** 打开客户评价操作 */
    handleScore() {
      this.openScoreWorkerOrder = true
      this.title = `业主评价【${this.currentRow.title}】的维修工单`
    },
    /** 客户评价操作 */
    handleSubmitScore() {
      this.$refs["scoreWorkerOrderForm"].validate(valid => {
        if (valid) {
          this.scoreWorkerOrderForm.id = this.currentRow.id;
          doRepairScore(this.scoreWorkerOrderForm).then(res => {
            this.$message.success("完成客户评价")
            this.handleQuery();
            this.openScoreWorkerOrder=false
          })
        }
      });
    },
    /** 打开物业回访操作 */
    handleVisit() {
      this.openVisitWorkerOrder = true
      this.title = `物业回访【${this.currentRow.title}】的维修工单`
    },
    /** 提交物业回访操作 */
    handleSubmitVisit() {
      this.$refs["visitWorkerOrderForm"].validate(valid => {
        if (valid) {
          this.visitWorkerOrderForm.id = this.currentRow.id;
          doRepairVisit(this.visitWorkerOrderForm).then(res => {
            this.$message.success("完成物业回访")
            this.handleQuery();
            this.openVisitWorkerOrder=false
          })
        }
      });
    },
    //选择维修人员
    selectRepairUser() {
      this.showSelectUserDialog = true;
      this.$nextTick(_ => {
        this.$refs.selectUser.initSelectUser();
      })
    },
    //选择维修人员之后的回调
    confirmSelectUser(user) {
      console.log(user)
      this.acceptWorkerOrderForm.repairUser = user.userId;
      this.acceptWorkerOrderForm.repairUserName = user.nickName;
      this.showSelectUserDialog = false;
    },
    //查看
    handleView(row){
      this.title="工单详情"
      this.showRepairDetail=true;
      this.currentRow=row;
    },
    //撤销保修
    handleCancel(){
      this.$confirm(`是否确定撤销【${this.currentRow.title}】的报修单`, '是否继续?', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
          doCancel(this.currentRow.id).then(res=>{
            this.$message.success("完成撤销")
            this.handleQuery();
          })
      });
    },
    //选下拉选中事件
    selectChange(row){
      //JRG-B27-1-102|3
      this.form.applyHouse=row.split("|")[0]
      this.form.ownerId=row.split("|")[1]
      console.log(row);
    }
  }
};
</script>
