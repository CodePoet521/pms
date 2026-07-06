<template>
  <div :id="id" style="width:100%;height:100%" />
</template>

<script>
import * as echarts from 'echarts'
let chart = null
export default {
  name: 'LineChart',
  data() {
    return { id: 'line-' + Math.random().toString(36).substr(2, 9) }
  },
  mounted() {
    window.addEventListener('resize', this.resize)
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.resize)
    chart && chart.dispose()
  },
  methods: {
    initChart(data, title = '趋势图') {
      this.$nextTick(() => {
        if (!chart) chart = echarts.init(document.getElementById(this.id))
        const option = {
          title: { text: title, left: 'center' },
          tooltip: { trigger: 'axis' },
          xAxis: { type: 'category', data: data.month },
          yAxis: { type: 'value' },
          series: [{
            data: data.value,
            type: 'line',
            smooth: true,
            itemStyle: { color: '#409EFF' },
            areaStyle: { opacity: 0.3 }
          }]
        }
        chart.setOption(option)
      })
    },
    resize() { chart && chart.resize() }
  }
}
</script>
