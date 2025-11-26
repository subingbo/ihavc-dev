module.exports = {
  plugins: {
    // 基础配置（适配750px设计稿，移动端主流）
    'postcss-px-to-viewport': [
      // 处理自己的代码（750px设计稿）
      {
        viewportWidth: 750, // 设计稿宽度（核心）
        viewportHeight: 1334, // 可选，设计稿高度
        unitPrecision: 5, // 转换精度（保留小数位数）
        viewportUnit: 'vw', // 目标单位（vw/vh）
        selectorBlackList: ['ignore-'], // 忽略的选择器（以ignore-开头的类不转换）
        minPixelValue: 1, // 小于1px的不转换
        mediaQuery: false, // 媒体查询中的px是否转换
        exclude: /node_modules/ // 排除node_modules（后续单独处理第三方组件）
      },
      // 处理第三方组件（如vant，设计稿是375px）
      {
        viewportWidth: 375,
        include: /node_modules\/vant/ // 只处理vant目录
      },
      // 若有PC端组件（如element-ui，设计稿1920px）
      {
        viewportWidth: 1920,
        include: /node_modules\/element-ui/
      }
    ]
  }
};