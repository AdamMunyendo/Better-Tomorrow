import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
  await prisma.user.update({
    where: { email: 'admin@bts.ac.ke' },
    data: { status: 'APPROVED' }
  });
  console.log('Admin approved');
}

main()
  .catch((e) => console.error(e))
  .finally(async () => await prisma.$disconnect());