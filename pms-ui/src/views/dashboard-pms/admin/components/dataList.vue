<template>
  <el-row :gutter="10" class="dataBoard">
    <el-col :span="6" class="dataBoard-item" v-for="(item, i) in menuList" :key="i">
      <el-card shadow="never">
        <div class="dataBoard-body">
          <i :class="item.icon + ' dataBoard-body-item dataBoard-body-item' + (i + 1)"></i>
          <div class="text">
            <p class="num">{{ item.num }}</p>
            <p class="name">{{ item.fullName }}</p>
          </div>
        </div>
      </el-card>
    </el-col>
  </el-row>
</template>
<script>
export default {
  data() {
    return {
      menuList: [],
    };
  },
  created() {

  },
  methods: {
    initData(delayFee, needPay) {
      console.log("ok")
      this.menuList.push({
        fullName: '待收费数据（条）',
        num: 30,
        icon: 'el-icon-message-solid',
      });
      this.menuList.push({
        fullName: '待收费金额（元）',
        num: 2000.00,
        icon: 'el-icon-finished',
      });
      this.menuList.push({
        fullName: '欠费数据（条）',
        num: 50,
        icon: 'el-icon-bell',
      });
      this.menuList.push({
        fullName: '欠费金额（元）',
        num: 5000,
        icon: 'el-icon-postcard',
      });
      this.menuList.push({
        fullName: '今日投诉',
        num: 1,
        icon: 'el-icon-postcard',
      });
      this.menuList.push({
        fullName: '投诉待办',
        num: 1,
        icon: 'el-icon-postcard',
      });
      this.menuList.push({
        fullName: '今日报修',
        num: 1,
        icon: 'el-icon-postcard',
      });
      this.menuList.push({
        fullName: '报修待办',
        num: 1,
        icon: 'el-icon-postcard',
      });
    },
  },
};
</script>
<style lang="scss" scoped>
.dataBoard {
  height: 100%;

  .dataBoard-item {
    height: 100%;
  }

  ::v-deep .el-card {
    width: 100%;
    height: 100%;

    .el-card__body {
      padding: 0;
      height: 100%;
    }
  }

  .dataBoard-body {
    padding-left: 30px;
    height: 100%;
    display: flex;
    align-items: center;

    .dataBoard-body-item {
      width: 66px;
      height: 66px;
      margin-right: 16px;
      border-radius: 50%;
      text-align: center;
      line-height: 66px;
      font-size: 36px;
      flex-shrink: 0;

      &.dataBoard-body-item1 {
        background: #f2ebfb;
        color: #7b1ae1;
      }

      &.dataBoard-body-item2 {
        background: #edf8fe;
        color: #4ab8ff;
      }

      &.dataBoard-body-item3 {
        background: #fff7e4;
        color: #ff8b58;
      }

      &.dataBoard-body-item4 {
        background: #cf4e6c;
        color: #fc5b87;
      }
      &.dataBoard-body-item5 {
        background: #3d7149;
        color: #6f152d;
      }
      &.dataBoard-body-item6 {
        background: #d59ca9;
        color: #819945;
      }
      &.dataBoard-body-item7 {
        background: #7d1f35;
        color: #436a2a;
      }
      &.dataBoard-body-item8 {
        background: #3faf8d;
        color: #3c3eb8;
      }
    }

    .text {
      display: inline-block;
      height: 56px;

      .num {
        font-size: 20px;
        line-height: 36px;
        margin: 0;
      }

      .name {
        font-size: 14px;
        color: #666;
        margin: 0;
      }
    }
  }
}
</style>
