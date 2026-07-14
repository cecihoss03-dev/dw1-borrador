-- CreateTable
CREATE TABLE "Turno" (
    "id" SERIAL NOT NULL,
    "hora_entrada" TIMESTAMP(3) NOT NULL,
    "hora_salida" TIMESTAMP(3) NOT NULL,
    "dias_descanso" VARCHAR(50) NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Turno_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Empleado" (
    "id" SERIAL NOT NULL,
    "ci" VARCHAR(20) NOT NULL,
    "nombre_completo" VARCHAR(100) NOT NULL,
    "email" VARCHAR(100) NOT NULL,
    "rol" VARCHAR(50) NOT NULL,
    "id_turno" INTEGER NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Empleado_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Empleado_ci_key" ON "Empleado"("ci");

-- CreateIndex
CREATE UNIQUE INDEX "Empleado_email_key" ON "Empleado"("email");

-- AddForeignKey
ALTER TABLE "Empleado" ADD CONSTRAINT "Empleado_id_turno_fkey" FOREIGN KEY ("id_turno") REFERENCES "Turno"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
