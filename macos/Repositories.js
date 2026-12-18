ObjC.import('Foundation');

function run() {
  const task = $.NSTask.alloc.init;
  task.launchPath = '/bin/sh';
  task.arguments = ['-c', 'exec "$HOME/.local/bin/repo-launcher" </dev/null >/dev/null 2>&1'];
  task.launch;
}
