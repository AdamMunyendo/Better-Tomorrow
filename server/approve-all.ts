import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
  await prisma.user.updateMany({
    where: {},
    data: { status: 'APPROVED' }
  });
  console.log('All users approved');
}

main()
  .catch((e) => console.error(e))
  .finally(async () => await prisma.$disconnect());