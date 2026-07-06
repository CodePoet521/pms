<template>
  <div class="dashboard-editor-container">
    <el-row style="border-radius: 4px;height:140px;margin:5px;">
        <dataList ref="dataList"/>
    </el-row>
    <el-row :gutter="10" style="height:500px;margin: 1px" >
      <el-col :span="12" style="height:500px">
        <pieChart ref="pieChartHouseState"/>
      </el-col>
      <el-col :span="12" style="height:500px">
        <doughnutChart ref="pieChart"/>
      </el-col>
      <el-col :span="12" style="height:450px">
        <mixedLineBarChart ref="barChart1"/>
      </el-col>
      <el-col :span="12" style="height:450px">
        <animationDelayBarChart ref="barChart2"/>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import dataList from './components/dataList'
import pieChart from './components/pieChart'
import doughnutChart from './components/doughnutChart'
import mixedLineBarChart from './components/mixedLineBarChart'
import animationDelayBarChart from './components/animationDelayBarChart'
import {statHouseState} from "@/api/stat/dashboard";

export default {
  name: 'DashboardAdmin',
  components: {
    dataList,
    pieChart,
    doughnutChart,
    mixedLineBarChart,
    animationDelayBarChart
  },
  data() {
    return {
      value1: '',
      charts: '',
    }
  },
  mounted() {
    this.init();
  },
  methods: {
      init() {
        console.log(this.$refs.dataList)
        this.$refs.dataList.initData();
        statHouseState().then(res=>{
          this.$nextTick(() => {
            //从后台请求数据
            this.$refs.pieChartHouseState.initChart(res.data,"铺位租售概览");
            this.$refs.pieChart.initChart(res.data,"商铺资产分布");
            this.$refs.barChart1.initChart({month:["一月","二月","三月","四月","五月"],value:[100,200,300,500,600]});
            this.$refs.barChart2.initChart({month:["一月","二月","三月","四月","五月"],value:[100,200,300,500,600]});
          });
        })
      }
  }
}
</script>

<style lang="scss" scoped>
.componey {
  font-size: 14px;
  text-align: center;
  color: #999;
  padding-bottom: 10px;
}

.dashboard-editor-container {
  background-color: #ebeef5;
  position: relative;
  width: 100%;
  overflow: hidden;

  .github-corner {
    position: absolute;
    top: 0px;
    border: 0;
    right: 0;
  }

  .chart-wrapper {
    background: #fff;
    padding: 16px 16px 0;
    margin-bottom: 20px;
  }
}
.dateSelect {
  position: absolute;
  right: 67px;
  top: 38px;
  z-index: 100;
  .el-date-editor {
    width: 160px;
  }
}
@media (max-width: 1024px) {
  .chart-wrapper {
    padding: 8px;
  }
}
</style>