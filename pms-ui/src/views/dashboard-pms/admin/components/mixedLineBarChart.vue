<template>
  <el-card shadow="never" class="portal-eChart-box">
    <div slot="header" class="portal-common-title">
      <span>{{ title }}</span>
    </div>
    <div class="eChart-box-body">
      <div ref="chart" id="chart" style="width:100%;height:400px;margin-top:10px;"></div>
    </div>
  </el-card>
</template>
<script>
import * as echarts from 'echarts';

require('echarts/theme/macarons') // echarts theme
import resize from './mixins/resize'

export default {
  mixins: [resize],
  data() {
    return {
      chart: null,
      currOption: {},
      isEmpty: false,
      title: '月度收费动态',
      option: {}
    }
  },
  mounted() {
  },
  methods: {
    initChart(data) {
      this.chart = echarts.init(this.$refs.chart)
      // 使用月度收费数据
      const month = ["一月", "二月", "三月", "四月", "五月", "六月", "七月", "八月", "九月", "十月", "十一月", "十二月"];
      const barData = [12500, 14800, 13200, 16500, 18200, 17500, 19800, 21000, 20500, 23000, 22800, 25600];
      const lineData = [11000, 13000, 14500, 15800, 17500, 16800, 19000, 20200, 21500, 22500, 24000, 26500];
      
      var option = {
        "color": ["#1890ff", "#52c41a"],
        "title": {
          "text": "月度收费动态",
          "left": "center"
        },
        "tooltip": {
          "trigger": "axis",
          "axisPointer": {
            "type": "cross"
          }
        },
        "legend": {
          "data": ["当月收费", "累计收费"],
          "bottom": 10
        },
        "grid": {
          "left": "3%",
          "right": "4%",
          "bottom": "15%",
          "containLabel": true
        },
        "xAxis": [{
          "type": "category",
          "data": month,
          "axisTick": {
            "alignWithLabel": true
          }
        }],
        "yAxis": [{
          "type": "value"
        }],
        "series": [
          {
            "name": "当月收费",
            "type": "bar",
            "barWidth": "30%",
            "data": barData
          },
          {
            "name": "累计收费",
            "type": "line",
            "data": lineData,
            "lineStyle": {
              "width": 3
            },
            "symbol": "circle",
            "symbolSize": 8
          }
        ]
      }
      this.chart.setOption(option)
      setTimeout(() => {
        this.$nextTick(() => {
          this.chart.resize();
        })
      }, 50);
    }
  },
  beforeDestroy() {
    if (!this.chart) return
    this.chart.dispose()
    this.chart = null
  }
}
</script>