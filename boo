# echo_bot.py
from aiogram import Bot, Dispatcher, Router
from aiogram.types import Message
from aiogram.filters import CommandStart
import asyncio
import logging

# Вставь сюда свой токен от @BotFather
BOT_TOKEN = "8553639919:AAE0ySiwcwoGeBo6gkYViJ-okLfPW66Cyr8"

# Настройка логгера (чтобы видеть ошибки)
logging.basicConfig(level=logging.INFO)

bot = Bot(token=BOT_TOKEN)
dp = Dispatcher()
router = Router()

# Обработчик команды /start
@router.message(CommandStart())
async def cmd_start(message: Message):
    await message.answer("Привет! Я эхо-бот. Напиши что-нибудь — я повторю.")

# Эхо — отвечает тем же текстом
@router.message()
async def echo(message: Message):
    await message.answer(message.text)

# Добавляем роутер в диспетчер
dp.include_router(router)

# Запуск бота
async def main():
    await dp.start_polling(bot)

if __name__ == "__main__":
    asyncio.run(main())
