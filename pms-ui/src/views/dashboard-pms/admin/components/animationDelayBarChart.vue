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
      title: '年度动画柱图',
      option: {}
    }
  },
  mounted() {
  },
  methods: {
    initChart(data) {
      this.chart = echarts.init(this.$refs.chart)
      // 使用年度收费数据
      const month = ["2018年", "2019年", "2020年", "2021年", "2022年", "2023年", "2024年"];
      const values = [1250000, 1480000, 1650000, 1920000, 2150000, 2380000, 2650000];
      
      // 为每个数据项设置不同的动画延迟
      const barData = values.map((value, index) => {
        return {
          value: value,
          itemStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: '#83bff6' },
              { offset: 0.5, color: '#188df0' },
              { offset: 1, color: '#188df0' }
            ])
          },
          animationDelay: index * 100 // 每个柱子的动画延迟时间依次增加
        };
      });
      
      var option = {
        "title": {
          "text": "年度收费统计",
          "left": "center"
        },
        "tooltip": {
          "trigger": "axis",
          "axisPointer": {
            "type": "shadow"
          }
        },
        "grid": {
          "left": "3%",
          "right": "4%",
          "bottom": "3%",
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
          "type": "value",
          "axisLabel": {
            "formatter": function(value) {
              return (value / 10000).toFixed(0) + '万';
            }
          }
        }],
        "series": [{
          "name": "年度收费金额",
          "type": "bar",
          "barWidth": "40%",
          "data": barData,
          "animationDelay": function(idx) {
            // 可以在这里进一步自定义动画延迟逻辑
            return idx * 100;
          },
          "emphasis": {
            "itemStyle": {
              "shadowBlur": 20,
              "shadowColor": "rgba(0, 0, 0, 0.3)"
            }
          }
        }],
        "animationEasing": "elasticOut",
        "animationDelayUpdate": function(idx) {
          return idx * 5;
        }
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