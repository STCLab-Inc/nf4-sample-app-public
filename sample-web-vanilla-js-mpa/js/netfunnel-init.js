// netfunnel-init.js
(function() {
  // Check if NetFUNNEL is already loaded
  if (window.NetFUNNEL || document.querySelector('script[data-nf-server-url]')) {
    return;
  }

  // Create and configure the NetFUNNEL script element
  var scriptNF = document.createElement("script");
  
  // Set required attributes
  scriptNF.setAttribute("data-nf-server-url", "https://nf4-onprem-demo-4525.stclab.com");
  scriptNF.setAttribute("data-nf-setting-url", "https://nf4-onprem-demo-4525.stclab.com/assets/nf-setting/1/nf-setting.json");
  scriptNF.setAttribute("data-nf-vwr-page-url", "https://nf4-onprem-demo-4525.stclab.com/content/netfunnel-statics/assets/vwr-page/1/index.html");
  scriptNF.setAttribute("data-nf-error-page-url", "https://nf4-onprem-demo-4525.stclab.com/content/netfunnel-statics/assets/vwr-page/error/errorPage.html");
  scriptNF.setAttribute("data-nf-retry-count", "1");
  scriptNF.setAttribute("data-nf-network-timeout", "10000");
  scriptNF.setAttribute("data-nf-use-network-recovery-mode", "true");
  scriptNF.setAttribute("data-nf-print-log", "true");
  
  // Set the script source
  scriptNF.src = "https://nf4-onprem-demo-4525.stclab.com/content/netfunnel-statics/agents/client/javascript/netfunnel-javascript-agent.js";
  
  // Insert the script at the beginning of head
  var head = document.head || document.getElementsByTagName('head')[0];
  head.insertBefore(scriptNF, head.firstChild);
})();
