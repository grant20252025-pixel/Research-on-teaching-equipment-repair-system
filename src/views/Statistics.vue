<script setup>
import * as echarts from 'echarts'
import {onMounted, reactive} from "vue";
import request from "@/utils/request";

const state = reactive({
    memberCount:'',
  workerCount:'',
  repairsCount:'',
  form:{
    repairsPieStartDate:null,
    repairsPieEndDate:null,
  }
})

onMounted(() => {
  //获取数量
  request.get('/statistics/memberCount').then(res => {
    state.memberCount = res.data
  })
  request.get('/statistics/workerCount').then(res => {
    state.workerCount = res.data
  })
  request.get('/statistics/repairsCount').then(res => {
    state.repairsCount = res.data
  })

  load()

})

const load = () =>{

  let repairsPieOption = {
    title: {
      text: '报修比例数量统计分析',
      left: 'center'
    },
    tooltip: {
      trigger: 'item',
      formatter: '{b}: {c} ({d}%)' // 添加此行以显示百分比
    },
    legend: {
      orient: 'vertical',
      left: 'left'
    },
    series: [
      {
        type: 'pie',
        radius: '50%',
        data: [],
        emphasis: {
          itemStyle: {
            shadowBlur: 10,
            shadowOffsetX: 0,
            shadowColor: 'rgba(0, 0, 0, 0.5)'
          }
        }
      }
    ]
  };
  let chart_repairsPie = echarts.init(document.getElementById("chart_repairsPie"))
  request.get('/statistics/repairsPie',{
    params:{
      repairsPieStartDate:state.form.repairsPieStartDate,
      repairsPieEndDate:state.form.repairsPieEndDate,
    }
  }).then(res => {
    if(res.data==null){
      chart_repairsPie.setOption(repairsPieOption)
      return;
    }
    repairsPieOption.series[0].data = res.data
    // 绘制图表
    chart_repairsPie.setOption(repairsPieOption)
  })





}


const repairsPie_search = () =>{
  load();
}
const repairsPie_clear = () =>{
  state.form.repairsPieStartDate=null
  state.form.repairsPieEndDate=null
}


</script>

<template>
  <div style="background-color: #ffffff;padding: 10px;border-radius: 10px;margin-top: 20px;">
    <div>
      <el-row :gutter="10">

        <el-col :span="8">
          <el-card style="height: 100px;">
            <div style="color: #888">用户总数</div>
            <div style="font-size: 24px; font-weight: bold; text-align: center">{{ state.memberCount.memberCount }}</div>
          </el-card>
        </el-col>
        <el-col :span="8">
          <el-card style="height: 100px;">
            <div style="color: #888">维修人员总数</div>
            <div style="font-size: 24px; font-weight: bold; text-align: center">{{ state.workerCount.workerCount }}</div>
          </el-card>
        </el-col>
        <el-col :span="8">
          <el-card style="height: 100px;">
            <div style="color: #888">报修总量</div>
            <div style="font-size: 24px; font-weight: bold; text-align: center">{{ state.repairsCount.repairsCount }}</div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <div style="margin: 20px 0;">
      <el-row :gutter="10">

        <el-col :span="24">
          <div style="height: 80px;text-align: center;">
            从：<el-date-picker v-model="state.form.repairsPieStartDate" type="date" value-format="YYYY-MM-DD" placeholder="开始时间" style="width:160px;"></el-date-picker>
            到：<el-date-picker v-model="state.form.repairsPieEndDate" type="date" value-format="YYYY-MM-DD" placeholder="结束时间" style="width:160px;"></el-date-picker>
            <el-button style="margin-left: 5px" @click="repairsPie_search" type="primary" >查询</el-button>
            <el-button style="margin-left: 5px" @click="repairsPie_clear" type="warning" plain>清空</el-button>
          </div>
          <div style="width:100%; height: 500px" id="chart_repairsPie"></div>
        </el-col>
      </el-row>
    </div>


  </div>
</template>
