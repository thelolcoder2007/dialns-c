#include <pj/os.h>
#include <pj/types.h>
#include <pjsua-lib/pjsua.h>
#include <pj/log.h>

#define THIS_FILE "main.c"

long thread_id = 1L;

static pj_status_t app_run(void) {
   pj_status_t status;

   // Start pjsua
   status = pjsua_start();
   if (status != PJ_SUCCESS) {
       pjsua_destroy();
       pjsua_perror(THIS_FILE, "Error starting pjsua", status);
       return status;
   }
   pj_thread_t* this_thread = pj_thread_this();
   pj_thread_register("main", &thread_id, &this_thread);
   // Run application loop
   while (1) {
       char choice[10];

       printf("Select menu: ");
       fgets(choice, sizeof(choice), stdin);
       printf("%s", choice);
   }
}

int main() {
  pj_status_t return_code = app_run();
  printf("Exit code: %u", (uint32_t)return_code);
  return 0;
}
