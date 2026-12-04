/* Firefox: tab audio capture is not available, so the stage spectrum feature is disabled. */
(()=>{
  'use strict';
  const TYPES=new Set(['stage-capture-start','stage-capture-stop','stage-capture-status','stage-offscreen-frame','stage-offscreen-ended']);
  const idOk=id=>Number.isSafeInteger(id)&&id>=0;
  function result(ok,tabId,error){
    const r={ok,active:false,tabId:idOk(tabId)?tabId:null};
    if(error)r.error=error;
    return r;
  }
  function handle(msg,sender,send){
    if(!msg||!TYPES.has(msg.type))return false;
    if(msg.type==='stage-capture-status'){send(result(true,msg.tabId));return false}
    send(result(false,msg.tabId,'Захват звука вкладки не поддерживается в Firefox'));
    return false;
  }
  globalThis.FKStageCapture=Object.freeze({handle,owns:msg=>typeof msg?.type==='string'&&msg.type.startsWith('stage-')});
})();
