<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="80px">
      <el-form-item label="客户姓名" prop="feeUserName">
        <el-input
          v-model="queryParams.feeUserName"
          placeholder="请输入客户姓名"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" size="mini" icon="el-icon-coordinate" @click="selectOwner">选 择</el-button>
        <el-button type="success" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd(undefined)"
        >预存
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-back"
          size="mini"
          @click="handleRefund(undefined)"
        >退费
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table border v-loading="loading" :data="prestoreList">
      <el-table-column label="ID" align="center" prop="id"/>
      <el-table-column label="客户编号" align="center" prop="feeUserId"/>
      <el-table-column label="客户姓名" align="center" prop="feeUserName"/>
      <el-table-column label="账户余额" align="center" prop="amt">
        <template slot-scope="{row}">
          <span style="color: red">￥{{ row.amt.toFixed(2) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="创建人" align="center" prop="createBy"/>
      <el-table-column label="创建时间" align="center" prop="createTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="更新人" align="center" prop="updateBy"/>
      <el-table-column label="更新时间" align="center" prop="updateTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.updateTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" fiexd="right" width="340px" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            icon="el-icon-plus"
            size="mini"
            type="primary"
            @click="handleAdd(scope.row)"
          >预存
          </el-button>
          <el-button
            icon="el-icon-back"
            size="mini"
            type="danger"
            @click="handleRefund(scope.row)"
          >退费
          </el-button>
          <el-button
            size="mini"
            icon="el-icon-s-fold"
            type="success"
            @click="handleCurrentRecode(scope.row)"
          >交易记录
          </el-button>
          <el-button
            size="mini"
            type="warning"
            icon="el-icon-user"
            @click="handleViewOwner(scope.row)"
          >客户信息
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

    <!--预存的弹出层-->
    <prestore-add ref="prestoreAdd" @after="getList" v-if="openAdd"></prestore-add>
    <!--弹费的弹出层-->
    <prestore-refund ref="prestoreRefund" @after="getList" v-if="openRefund"></prestore-refund>
    <!--业主信息-->
    <user-detail ref="userDetail" v-if="showDetail"></user-detail>
    <!--选择业主组件-->
    <select-box ref="selectQueryOwner" v-if="showQuerySelectOwner" @select="querySelect"></select-box>
    <!--交易记录-->
    <prestore-recode ref="prestoreRecode" @after="getList" v-if="openPrestoreRecode"></prestore-recode>
  </div>
</template>

<script>
import {listPrestore} from "@/api/pay/prestore";
import prestoreAdd from "@/views/pay/prestore/prestoreAdd";
import prestoreRefund from "@/views/pay/prestore/prestoreRefund";
import prestoreRecode from "@/views/pay/prestore/prestoreRecode";
import userDetail from "@/views/owner/user/detail/index"
import SelectBox from "@/views/owner/user/selectBox";

export default {
  name: "Prestore",
  components: {
    prestoreAdd,
    prestoreRefund,
    userDetail,
    SelectBox,
    prestoreRecode
  },
  data() {
    return {
      // 遮罩层
      loading: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 费用预存表格数据
      prestoreList: [],
      // 弹出层标题
      title: "",
      // 是否显示预存
      openAdd: false,
      // 是否显示退费
      openRefund: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        feeUserName: null
      },
      //是否打开详情
      showDetail: false,
      //是否打开查询选择的选择客户
      showQuerySelectOwner: false,
      //是否打开交易记录的弹出层
      openPrestoreRecode: false
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询费用预存列表 */
    getList() {
      this.loading = true;
      listPrestore(this.queryParams).then(response => {
        this.prestoreList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    /** 新增预存操作 */
    handleAdd(row) {
      this.openAdd = true;
      this.$nextTick(() => {
        this.$refs.prestoreAdd.init(row);
      });
    },
    /** 新增退费操作 */
    handleRefund(row) {
      this.openRefund = true;
      this.$nextTick(() => {
        this.$refs.prestoreRefund.init(row);
      });
    },
    //客户信息
    handleViewOwner(row) {
      this.showDetail = true;
      this.$nextTick(() => {
        this.$refs.userDetail.init(row.feeUserId);
      });
    },
    //查询条件里面选择客户之后的回调
    querySelect(row) {
      this.queryParams.feeUserName = row.username
    },
    //选择业主
    selectOwner() {
      this.showQuerySelectOwner = true;
      this.$nextTick(() => {
        this.$refs.selectQueryOwner.init();
      });
    },
    //查看当前行业主的交易记录
    handleCurrentRecode(row) {
      this.openPrestoreRecode = true;
      this.$nextTick(() => {
        this.$refs.prestoreRecode.init(row);
      });
    }
  }
};
</script>
