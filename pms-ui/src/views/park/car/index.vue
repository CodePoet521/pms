<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="100px">
      <el-form-item label="车牌号" prop="numberPlate">
        <el-input
          v-model="queryParams.numberPlate"
          placeholder="请输入车牌号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="当前停车场" prop="parkId">
         <el-select v-model="queryParams.parkId" style="width:100%"  @keyup.enter.native="handleQuery" placeholder="停车场">
            <el-option
              v-for="item in parkLists" :key="item.id"
              :label="item.name"
              :value="item.id"
            ></el-option>
          </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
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
          @click="handleAdd"
          v-hasPermi="['park:car:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['park:car:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['park:car:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['park:car:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="carList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="序号" align="center" prop="id" />
      <el-table-column label="车牌号" align="center" prop="numberPlate" />
      <el-table-column label="当前停车场" align="center" prop="parkId">
        <template slot-scope="scope">
          <div v-for="item in parkLists" :key="item.id" v-if="item.id==scope.row.parkId">
          {{item.name}}</div>
        </template>
      </el-table-column>
      <el-table-column label="联系方式" align="center" prop="phone" />
      <el-table-column label="入场放行方式" align="center" prop="type">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.park_car_in_type" :value="scope.row.type"/>
        </template>
      </el-table-column>
      <el-table-column label="进场时间" align="center" prop="startTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.startTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="离场时间" align="center" prop="endTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.endTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
       <el-table-column label="状态" align="center" prop="state">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.park_car_state" :value="scope.row.state"/>
        </template>
      </el-table-column>
      <el-table-column label="用户姓名" align="center" prop="user" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['park:car:edit']"
          >手动离场</el-button>
        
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

    <!-- 添加或修改场内车辆对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="车牌号" prop="numberPlate">
          <el-input v-model="form.numberPlate" placeholder="请输入车牌号"  :disabled="isLeave"/>
        </el-form-item>
        <el-form-item label="当前停车场" prop="parkId">
           <el-select v-model="form.parkId" style="width:100%" :disabled="isLeave"  placeholder="停车场">
            <el-option
              v-for="item in parkLists" :key="item.id"
              :label="item.name"
              :value="item.id"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="用户姓名" prop="user" v-if="!isLeave">
          <el-input v-model="form.user" placeholder="请输入用户姓名" />
        </el-form-item>
        <el-form-item label="联系方式" prop="phone" v-if="!isLeave">
          <el-input v-model="form.phone" placeholder="请输入联系方式"  />
        </el-form-item>
        <el-form-item label="入场时间" prop="startTime">
          <el-date-picker clearable
            v-model="form.startTime"
            type="date"
            style="width:100%"
            :disabled="isLeave"
            value-format="yyyy-MM-dd"
            placeholder="请选择入场时间">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="离场时间" prop="endTime"  v-if="isLeave">
          <el-date-picker clearable
            v-model="form.endTime"
            type="date"
            style="width:100%"
            value-format="yyyy-MM-dd"
            placeholder="请选择入场时间">
          </el-date-picker>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listCar, getCar, delCar, addCar, updateCar } from "@/api/park/car";
import {getAllParkingLoat}  from "@/api/park/parkingLoat"

export default {
  name: "Car",
  dicts: ['park_car_in_type', 'park_car_state'],
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 场内车辆表格数据
      carList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        numberPlate: null,
        parkId: null,
        user: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        numberPlate: [
          { required: true, message: "车牌号不能为空", trigger: "blur" }
        ],
        parkId: [
          { required: true, message: "当前停车场不能为空", trigger: "blur" }
        ],
      },
      parkLists:[],
      isLeave:false,
    };
  },
  created() {
    this.getList();
    this.doGetAllParkingLoat();
  },
  methods: {
      doGetAllParkingLoat(){
          getAllParkingLoat().then(res=>{
            this.parkLists = res.data;
      })
    },

    /** 查询场内车辆列表 */
    getList() {
      this.loading = true;
      listCar(this.queryParams).then(response => {
        this.carList = response.rows;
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
        numberPlate: null,
        parkId: null,
        phone: null,
        state: null,
        type: null,
        startTime: null,
        endTime: null,
        remark: null,
        createBy: null,
        createTime: null,
        updateBy: null,
        updateTime: null,
        user: null
      };
      this.resetForm("form");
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
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.id)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.isLeave = false;
      this.open = true;
      this.title = "添加场内车辆";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const id = row.id || this.ids
      getCar(id).then(response => {
        this.form = response.data;
        this.open = true;
        this.isLeave = true;
        this.title = "车辆手动出场";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateCar(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addCar(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids;
      this.$modal.confirm('是否确认删除场内车辆编号为"' + ids + '"的数据项？').then(function() {
        return delCar(ids);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('park/car/export', {
        ...this.queryParams
      }, `car_${new Date().getTime()}.xlsx`)
    }
  }
};
</script>
