import os from 'os';

export default async (_req: any, res: any) => {
  let geo: any = {};
  try {
    geo = await (await fetch('https://ipinfo.io/json')).json();
  } catch (e: any) {
    geo = { err: String(e) };
  }
  res.status(200).json({
    ok: true,
    platform: 'nhost-functions',
    uname: os.type() + ' ' + os.release() + ' ' + os.arch(),
    cpus: os.cpus().length,
    ram_mb: Math.round(os.totalmem() / 1048576),
    geo
  });
};
