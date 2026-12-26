import { RpcProvider } from 'worker-rpc';
import EB from '6502.ts/lib/web/stella/service/worker/EmulationBackend';
const EmulationBackend=EB.default||EB;
const rpc=new RpcProvider((m,t)=>postMessage(m,t));
onmessage=e=>rpc.dispatch(e.data);
new EmulationBackend(rpc).startup();
