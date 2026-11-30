{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
module MusicRunnable (module MusicRunnable, module ARunnable) where

import ARunnable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, run, run_super, run_impl, baseMusicService, player, intent)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified BaseMusicService -- same package or java.lang
import qualified Thread -- same package or java.lang
import qualified Service -- android.app.Service
import qualified Intent -- android.content.Intent
import qualified MediaPlayer -- android.media.MediaPlayer
import qualified IBinder -- android.os.IBinder
import qualified NullAndroidCanvas -- org.allbinary.android.NullAndroidCanvas
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonStateStrings -- org.allbinary.string.CommonStateStrings
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ARunnable -- org.allbinary.thread.ARunnable

default (Int, Int64, Double)

data MusicRunnable = MusicRunnable
    { header_ :: JavaHeader
    , base :: ARunnable.ARunnable
    , baseMusicService :: IORef (BaseMusicService.BaseMusicService)
    , player :: IORef (MediaPlayer.MediaPlayer)
    , intent :: IORef (Intent.Intent)
    }

instance JavaNull MusicRunnable where
    javaNull = javaNullRecord "MusicRunnable"

instance JavaEquals MusicRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MusicRunnable where
    (==) = jrecordEquals

instance JavaObjectClass MusicRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.music.MusicRunnable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ARunnable.ARunnable) a => JavaFieldOf.JFieldOf n MusicRunnable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BaseMusicService.BaseMusicService)) => JavaFieldOf.JFieldOf "baseMusicService" MusicRunnable a where
    jfieldOf object = object.baseMusicService

instance (a ~ (MediaPlayer.MediaPlayer)) => JavaFieldOf.JFieldOf "player" MusicRunnable a where
    jfieldOf object = object.player

instance (a ~ (Intent.Intent)) => JavaFieldOf.JFieldOf "intent" MusicRunnable a where
    jfieldOf object = object.intent

newRecord_ :: IO MusicRunnable
newRecord_ = do
    base <- ARunnable.newRecord_
    let header_ = base.header_
    baseMusicService <- newIORef javaNull
    player <- newIORef javaNull
    intent <- newIORef javaNull
    let this = MusicRunnable header_ base baseMusicService player intent
    jregisterLevel header_ this
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: MusicRunnable -> IO ()
initFields_ this = do
    pure ()

new_3 :: BaseMusicService.BaseMusicService -> MediaPlayer.MediaPlayer -> Intent.Intent -> IO MusicRunnable
new_3 baseMusicService player intent = do
    this <- newRecord_
    init_3 this baseMusicService player intent
    pure this

init_3 :: MusicRunnable -> BaseMusicService.BaseMusicService -> MediaPlayer.MediaPlayer -> Intent.Intent -> IO ()
init_3 this baseMusicService player intent = do
        ARunnable.init_ this.base
        initFields_ this
        jset (this).baseMusicService (baseMusicService)
        jset (this).player (player)
        jset (this).intent (intent)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: MusicRunnable))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: MusicRunnable))

run_impl :: MusicRunnable -> IO (())
run_impl this = do
        logUtil <- (LogUtil.getInstance)
        commonStrings <- (CommonStrings.getInstance)
        commonStateStrings <- (CommonStateStrings.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) this (jget (commonStateStrings).oN_START_COMMAND) e)
            ) $ do
            fix $ \loop -> pure () >>= \() -> when (jio (MediaPlayer.isPlaying ((jget (this).player)))) $ javaIteration (loop) $ do
                Control.Monad.void (LogUtil.putF logUtil (jget ((jget (this).baseMusicService)).wAITING_FOR_MUSIC_TO_END) this (jget (commonStateStrings).oN_START_COMMAND))
                Control.Monad.void (threadDelay (Prelude.fromIntegral 1200 * 1000))
            Control.Monad.void (BaseMusicService.onStartCommandIntent ((jget (this).baseMusicService)) (jget (this).intent))
        pure ()


