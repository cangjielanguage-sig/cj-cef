#include "other_process.h"

other_app *other_app_create_t() {
    other_app *app = (other_app *) calloc(1, sizeof(other_app));
    app->cef_app.base.size = sizeof(cef_app_t);

    return app;
}