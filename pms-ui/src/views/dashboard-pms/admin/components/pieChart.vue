<template>
  <el-card shadow="never" class="portal-eChart-box">
    <div slot="header" class="portal-common-title">
      <span>{{title}}</span>
    </div>
    <div class="eChart-box-body">
      <div ref="chart" id="chart" v-show="!isEmpty" style="width:100%;height:400px;margin-top:10px;"></div>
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
      isEmpty: false,
      title: '铺位租售概览',
      option: {}
    }
  },
  mounted() {
  },
  watch: {
  },
  methods: {
    initChart(data,title) {
      this.chart = echarts.init(this.$refs.chart)
      var option = {
			"title": {
				"text": title,
				"left": "center"
			},
			"tooltip": {
				"trigger": "item",
				"formatter": "{a} <br/>{b} : {c} ({d}%)"
			},
			"legend": {
				"bottom": 10,
				"left": "center",
				"data": data
			},
			"series": [{
        "name":"实时数据",
				"type": "pie",
				"radius": "65%",
				"center": ["50%", "50%"],
				"data": data,
				"emphasis": {
					"itemStyle": {
						"shadowBlur": 10,
						"shadowOffsetX": 0,
						"shadowColor": "rgba(0, 0, 0, 0.5)"
					}
				}
			}]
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
