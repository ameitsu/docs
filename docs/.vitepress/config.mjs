import { defineConfig } from 'vitepress'

// 侧栏由 Docs Console 生成，别手改这个文件；要改显示名去 DC 里改
import sidebar from './sidebar.generated.mjs'

// https://vitepress.dev/reference/site-config
export default defineConfig({
  base: '/docs/',
  title: "Cyberpark Docs by Ameitsu",
  description: "The repository of trivial stories and others.",

  head: [
    ['link', { rel: 'icon', type: 'image/png', sizes: '32x32', href: '/docs/favicon-32.png' }],
    ['link', { rel: 'icon', type: 'image/png', sizes: '192x192', href: '/docs/favicon-192.png' }],
    ['link', { rel: 'apple-touch-icon', sizes: '180x180', href: '/docs/apple-touch-icon.png' }],
  ],

  themeConfig: {
    // https://vitepress.dev/reference/default-theme-config
    nav: [
      { text: 'Home', link: '/' },

      {text:"Cyberpark Tales",link:"/Cyberpark Tales/once-upon-a-time-in-cyberpark"},
      {text:"站务文件",link:"/stdfiles/std-main"},
      {text:"Xtra",link:"/extras/xtra-main"},
    ],

    sidebar,

    socialLinks: [
      { icon: 'public/favicon-32.png', link: 'https://ameitsu.github.io' }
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
