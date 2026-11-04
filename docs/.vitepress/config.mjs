import { defineConfig } from 'vitepress'

// https://vitepress.dev/reference/site-config
export default defineConfig({
  base: '/docs/',
  title: "Cyberpark Docs by Ameitsu",
  description: "The repository of trivial stories and others.",
  themeConfig: {
    // https://vitepress.dev/reference/default-theme-config
    nav: [
      { text: 'Home', link: '/' },

      {text:"Cyberpark Tales",link:"/Cyberpark Tales/once-upon-a-time-in-cyberpark"},
      {text:"站务文件",link:"/stdfiles/std-main"},
      {text:"Xtra",link:"/extras/xtra-main"},
    ],

    sidebar: [
      {
        text: 'Cyberpark Tales',
        items: [
          { text: 'Once upon a Time in Cyberpark', link: '/Cyberpark Tales/once-upon-a-time-in-cyberpark' },
        ],
      },
      {
        text:"站务文件",
        items:[
          {text:"站务文件概述",link:"/stdfiles/std-main"},
          {text:"站务1号 常用复制",link:"/stdfiles/std-01-snippets"},
          {text:"站务2号 站务图片",link:"/stdfiles/std-02-images"},
          {text:"站务4号 颜色方案",link:"/stdfiles/std-04-color-scheme"},
        ]
      },
      {
        text:"Xtra",
        items:[
          {text:"Xtra 概述",link:"/extras/xtra-main"},
        ]
      },
    ],

    socialLinks: [
      { icon: 'https://cdn.jsdelivr.net/gh/ameitsu/SproutLink@main/imgCPBK.jpg', link: 'https://ameitsu.github.io' }
    ],

    search: {
  provider: 'local',
  options: {
    miniSearch: {
            options: {
        tokenize: (text) => text.match(/[\u4e00-\u9fa5]|[^\s\u4e00-\u9fa5]+/g) || []
      }
    }
  }
}
  }
})
