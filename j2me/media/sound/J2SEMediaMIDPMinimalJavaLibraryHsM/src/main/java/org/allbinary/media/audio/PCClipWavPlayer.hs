{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module PCClipWavPlayer (module PCClipWavPlayer, module BasicPlayer) where

import BasicPlayer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, close, close_super, close_impl, close2, close2_super, close2_impl, getContentType, getContentType_super, getContentType_impl, start, start_super, start_impl, start2, start2_super, start2_impl, create, create_super, create_impl, stop, stop_super, stop_impl, stop2, stop2_super, stop2_impl, getControl, getControl_super, getControl_impl, getControls, getControls_super, getControls_impl, setVolume, setVolume_super, setVolume_impl, getVolume, getVolume_super, getVolume_impl, setVolumeF, setVolumeF_super, setVolumeF_impl, getDuration, getDuration_super, getDuration_impl, update, update_super, update_impl, logUtil, audioInputStream, clip)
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
import qualified NullAudioFormat -- same package or java.lang
import qualified NullClip -- same package or java.lang
import qualified NullControl -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified ThreadPool -- same package or java.lang
import qualified ARunnable -- org.allbinary.thread.ARunnable
import qualified ByteArrayInputStream -- java.io.ByteArrayInputStream
import qualified InputStream -- java.io.InputStream
import qualified Control -- javax.microedition.media.Control
import qualified MediaException -- javax.microedition.media.MediaException
import qualified PlayerListener -- javax.microedition.media.PlayerListener
import qualified AudioInputStream -- javax.sound.sampled.AudioInputStream
import qualified AudioSystem -- javax.sound.sampled.AudioSystem
import qualified Clip -- javax.sound.sampled.Clip
import qualified FloatControl -- javax.sound.sampled.FloatControl
import qualified LineEvent -- javax.sound.sampled.LineEvent
import qualified LineListener -- javax.sound.sampled.LineListener
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified MusicThreadPool -- org.allbinary.thread.MusicThreadPool
import qualified BasicPlayer

default (Int, Int64, Double)

-- implements LineListener
data PCClipWavPlayer = PCClipWavPlayer
    { header_ :: JavaHeader
    , base :: BasicPlayer.BasicPlayer
    , logUtil :: IORef (LogUtil.LogUtil)
    , audioInputStream :: IORef (AudioInputStream.AudioInputStream)
    , clip :: IORef (Clip.Clip)
    }

instance JavaNull PCClipWavPlayer where
    javaNull = javaNullRecord "PCClipWavPlayer"

instance JavaEquals PCClipWavPlayer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PCClipWavPlayer where
    (==) = jrecordEquals

instance JavaObjectClass PCClipWavPlayer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.PCClipWavPlayer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicPlayer.BasicPlayer) a => JavaFieldOf.JFieldOf n PCClipWavPlayer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" PCClipWavPlayer a where
    jfieldOf object = object.logUtil

instance (a ~ (AudioInputStream.AudioInputStream)) => JavaFieldOf.JFieldOf "audioInputStream" PCClipWavPlayer a where
    jfieldOf object = object.audioInputStream

instance (a ~ (Clip.Clip)) => JavaFieldOf.JFieldOf "clip" PCClipWavPlayer a where
    jfieldOf object = object.clip

newRecord_ :: IO PCClipWavPlayer
newRecord_ = do
    base <- BasicPlayer.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    audioInputStream <- newIORef javaNull
    clip <- newIORef javaNull
    let this = PCClipWavPlayer header_ base logUtil audioInputStream clip
    jregisterLevel header_ this
    LineListener.registerInterface_ header_
    jregisterMethod header_ "close" (\() -> close_impl this)
    jregisterMethod header_ "close2" (\() -> close2_impl this)
    jregisterMethod header_ "getContentType" (\() -> getContentType_impl this)
    jregisterMethod header_ "start" (\() -> start_impl this)
    jregisterMethod header_ "start2" (\() -> start2_impl this)
    jregisterMethod header_ "create" (\() -> create_impl this)
    jregisterMethod header_ "stop" (\() -> stop_impl this)
    jregisterMethod header_ "stop2" (\() -> stop2_impl this)
    jregisterMethod header_ "getControl" (\() -> getControl_impl this)
    jregisterMethod header_ "getControls" (\() -> getControls_impl this)
    jregisterMethod header_ "setVolume" (\() -> setVolume_impl this)
    jregisterMethod header_ "getVolume" (\() -> getVolume_impl this)
    jregisterMethod header_ "setVolumeF" (\() -> setVolumeF_impl this)
    jregisterMethod header_ "getDuration" (\() -> getDuration_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: PCClipWavPlayer -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: InputStream.InputStream -> IO PCClipWavPlayer
new_1 inputStream = do
    this <- newRecord_
    init_1 this inputStream
    pure this

init_1 :: PCClipWavPlayer -> InputStream.InputStream -> IO ()
init_1 this inputStream = do
        BasicPlayer.init_ this.base
        initFields_ this
        audioInputStream <- newIORef =<< (AudioInputStream.new_3 (jio (ByteArrayInputStream.new_1 (jget ((jio (NullUtil.getInstance))).nULL_BYTE_ARRAY))) (NullAudioFormat.nULL_AUDIO_FORMAT) 0)
        clip <- newIORef =<< (fmap (\value_ -> javaCast value_ :: Clip.Clip) (NullClip.new_))
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            assignedValue <- (AudioSystem.getAudioInputStream inputStream)
            jset audioInputStream (assignedValue)
            assignedValue <- (PCClipWavPlayer.create this (jget audioInputStream))
            jset clip (assignedValue)
            when ((jget clip) == javaNull) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Clip was null" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) (JavaException "Exception" ""))
                javaThrow ((JavaException "RuntimeException" ""))
        jset (this).audioInputStream ((jget audioInputStream))
        jset (this).clip ((jget clip))
        pure ()


close :: (JavaObjectClass this_) => this_ -> IO (())
close object_ = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: PCClipWavPlayer))) ()

close_super :: (JavaObjectClass this_) => this_ -> IO (())
close_super object_ = (close_impl (javaCast object_ :: PCClipWavPlayer))

close_impl :: PCClipWavPlayer -> IO (())
close_impl this = do
        Control.Monad.void (ThreadPool.runTask ((jio (MusicThreadPool.getInstance))) (javaCast (jio (ARunnable.new_ >>= anonymousPCClipWavPlayer0_ this))))
        pure ()


-- throws Exception
close2 :: (JavaObjectClass this_) => this_ -> IO (())
close2 object_ = jmethod object_ "close2" (\() -> (close2_impl (javaCast object_ :: PCClipWavPlayer))) ()

close2_super :: (JavaObjectClass this_) => this_ -> IO (())
close2_super object_ = (close2_impl (javaCast object_ :: PCClipWavPlayer))

close2_impl :: PCClipWavPlayer -> IO (())
close2_impl this = do
        Control.Monad.void (Clip.drain ((jget (this).clip)))
        Control.Monad.void (Clip.flush ((jget (this).clip)))
        Control.Monad.void (Clip.close ((jget (this).clip)))
        pure ()


getContentType :: (JavaObjectClass this_) => this_ -> IO (String)
getContentType object_ = jmethod object_ "getContentType" (\() -> (getContentType_impl (javaCast object_ :: PCClipWavPlayer))) ()

getContentType_super :: (JavaObjectClass this_) => this_ -> IO (String)
getContentType_super object_ = (getContentType_impl (javaCast object_ :: PCClipWavPlayer))

getContentType_impl :: PCClipWavPlayer -> IO (String)
getContentType_impl this = do
        jpure ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))


-- throws MediaException
start :: (JavaObjectClass this_) => this_ -> IO (())
start object_ = jmethod object_ "start" (\() -> (start_impl (javaCast object_ :: PCClipWavPlayer))) ()

start_super :: (JavaObjectClass this_) => this_ -> IO (())
start_super object_ = (start_impl (javaCast object_ :: PCClipWavPlayer))

start_impl :: PCClipWavPlayer -> IO (())
start_impl this = do
        Control.Monad.void (ThreadPool.runTask ((jio (MusicThreadPool.getInstance))) (javaCast (jio (ARunnable.new_ >>= anonymousPCClipWavPlayer1_ this))))
        pure ()


-- throws Exception
start2 :: (JavaObjectClass this_) => this_ -> IO (())
start2 object_ = jmethod object_ "start2" (\() -> (start2_impl (javaCast object_ :: PCClipWavPlayer))) ()

start2_super :: (JavaObjectClass this_) => this_ -> IO (())
start2_super object_ = (start2_impl (javaCast object_ :: PCClipWavPlayer))

start2_impl :: PCClipWavPlayer -> IO (())
start2_impl this = do
        Control.Monad.void (Clip.setFramePosition ((jget (this).clip)) 0)
        Control.Monad.void (Clip.loop_ ((jget (this).clip)) (jio (BasicPlayer.getLoopCount this)))
        Control.Monad.void (Clip.start ((jget (this).clip)))
        Control.Monad.void (BasicPlayer.start_super this.base)
        pure ()


-- throws Exception
create :: (JavaObjectClass this_) => this_ -> AudioInputStream.AudioInputStream -> IO (Clip.Clip)
create object_ a1 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: PCClipWavPlayer))) () a1

create_super :: (JavaObjectClass this_) => this_ -> AudioInputStream.AudioInputStream -> IO (Clip.Clip)
create_super object_ a1 = (create_impl (javaCast object_ :: PCClipWavPlayer)) a1

create_impl :: PCClipWavPlayer -> AudioInputStream.AudioInputStream -> IO (Clip.Clip)
create_impl this audioInputStream = do
        clip <- (AudioSystem.getClip)
        Control.Monad.void (Clip.addLineListener clip this)
        Control.Monad.void (Clip.open clip audioInputStream)
        jpure (clip)


-- throws MediaException
stop :: (JavaObjectClass this_) => this_ -> IO (())
stop object_ = jmethod object_ "stop" (\() -> (stop_impl (javaCast object_ :: PCClipWavPlayer))) ()

stop_super :: (JavaObjectClass this_) => this_ -> IO (())
stop_super object_ = (stop_impl (javaCast object_ :: PCClipWavPlayer))

stop_impl :: PCClipWavPlayer -> IO (())
stop_impl this = do
        Control.Monad.void (ThreadPool.runTask ((jio (MusicThreadPool.getInstance))) (javaCast (jio (ARunnable.new_ >>= anonymousPCClipWavPlayer2_ this))))
        pure ()


-- throws Exception
stop2 :: (JavaObjectClass this_) => this_ -> IO (())
stop2 object_ = jmethod object_ "stop2" (\() -> (stop2_impl (javaCast object_ :: PCClipWavPlayer))) ()

stop2_super :: (JavaObjectClass this_) => this_ -> IO (())
stop2_super object_ = (stop2_impl (javaCast object_ :: PCClipWavPlayer))

stop2_impl :: PCClipWavPlayer -> IO (())
stop2_impl this = do
        Control.Monad.void (Clip.stop ((jget (this).clip)))
        Control.Monad.void (BasicPlayer.stop_super this.base)
        pure ()


getControl :: (JavaObjectClass this_) => this_ -> String -> IO (Control.Control)
getControl object_ a1 = jmethod object_ "getControl" (\() -> (getControl_impl (javaCast object_ :: PCClipWavPlayer))) () a1

getControl_super :: (JavaObjectClass this_) => this_ -> String -> IO (Control.Control)
getControl_super object_ a1 = (getControl_impl (javaCast object_ :: PCClipWavPlayer)) a1

getControl_impl :: PCClipWavPlayer -> String -> IO (Control.Control)
getControl_impl this controlType = do
        (fmap (\value_ -> javaCast value_ :: Control.Control) (NullControl.new_))


getControls :: (JavaObjectClass this_) => this_ -> IO (JavaArray (Control.Control))
getControls object_ = jmethod object_ "getControls" (\() -> (getControls_impl (javaCast object_ :: PCClipWavPlayer))) ()

getControls_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (Control.Control))
getControls_super object_ = (getControls_impl (javaCast object_ :: PCClipWavPlayer))

getControls_impl :: PCClipWavPlayer -> IO (JavaArray (Control.Control))
getControls_impl this = do
        jpure ((jnewArray (0) javaNull :: JavaArray (Control.Control)))


setVolume :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
setVolume object_ a1 a2 = jmethod object_ "setVolume" (\() -> (setVolume_impl (javaCast object_ :: PCClipWavPlayer))) () a1 a2

setVolume_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
setVolume_super object_ a1 a2 = (setVolume_impl (javaCast object_ :: PCClipWavPlayer)) a1 a2

setVolume_impl :: PCClipWavPlayer -> Int -> Int -> IO (())
setVolume_impl this leftVolume rightVolume = do
        Control.Monad.void (PCClipWavPlayer.setVolumeF this (((Prelude.fromIntegral leftVolume)) / 100.0))
        pure ()


getVolume :: (JavaObjectClass this_) => this_ -> IO (Float)
getVolume object_ = jmethod object_ "getVolume" (\() -> (getVolume_impl (javaCast object_ :: PCClipWavPlayer))) ()

getVolume_super :: (JavaObjectClass this_) => this_ -> IO (Float)
getVolume_super object_ = (getVolume_impl (javaCast object_ :: PCClipWavPlayer))

getVolume_impl :: PCClipWavPlayer -> IO (Float)
getVolume_impl this = do
        masterGainFloatControl <- jpure ((javaCast (jio (Clip.getControl ((jget this.clip)) (jget (FloatControl.type_).mASTER_GAIN))) :: FloatControl.FloatControl))
        jpure ((Prelude.realToFrac ((10.0) ** (((jio (FloatControl.getValue masterGainFloatControl)) / 20.0)))))


setVolumeF :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setVolumeF object_ a1 = jmethod object_ "setVolumeF" (\() -> (setVolumeF_impl (javaCast object_ :: PCClipWavPlayer))) () a1

setVolumeF_super :: (JavaObjectClass this_) => this_ -> Float -> IO (())
setVolumeF_super object_ a1 = (setVolumeF_impl (javaCast object_ :: PCClipWavPlayer)) a1

setVolumeF_impl :: PCClipWavPlayer -> Float -> IO (())
setVolumeF_impl this volume = do
        when ((volume < 0.0) || (volume > 1.0)) $ do
            javaThrow ((JavaException "IllegalArgumentException" ("Volume: " ++ javaToString volume)))
        masterGainFloatControl <- jpure ((javaCast (jio (Clip.getControl ((jget (this).clip)) (jget (FloatControl.type_).mASTER_GAIN))) :: FloatControl.FloatControl))
        Control.Monad.void (FloatControl.setValue masterGainFloatControl (20.0 * (Prelude.realToFrac (Prelude.logBase 10 (Prelude.realToFrac volume :: Double)))))
        pure ()


getDuration :: (JavaObjectClass this_) => this_ -> IO (Int64)
getDuration object_ = jmethod object_ "getDuration" (\() -> (getDuration_impl (javaCast object_ :: PCClipWavPlayer))) ()

getDuration_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
getDuration_super object_ = (getDuration_impl (javaCast object_ :: PCClipWavPlayer))

getDuration_impl :: PCClipWavPlayer -> IO (Int64)
getDuration_impl this = do
        jpure (((jio (Clip.getMicrosecondLength ((jget (this).clip)))) `quot` 1000))


update :: (JavaObjectClass this_) => this_ -> LineEvent.LineEvent -> IO (())
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: PCClipWavPlayer))) () a1

update_super :: (JavaObjectClass this_) => this_ -> LineEvent.LineEvent -> IO (())
update_super object_ a1 = (update_impl (javaCast object_ :: PCClipWavPlayer)) a1

update_impl :: PCClipWavPlayer -> LineEvent.LineEvent -> IO (())
update_impl this event = do
        when (jio (LineEvent.equals ((jio (LineEvent.getType event))) (jget (LineEvent.type_).sTOP))) $ do
            size <- (BasicArrayList.size ((jget (JavaFieldOf.jfieldOf @"listenersList" (this)))))
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                listener <- jpure ((javaCast (jio (BasicArrayList.get ((jget (JavaFieldOf.jfieldOf @"listenersList" (this)))) size)) :: PlayerListener.PlayerListener))
                Control.Monad.void (PlayerListener.playerUpdate listener (javaCast this) (PlayerListener.eND_OF_MEDIA) (javaNull :: JavaObject))
        pure ()


-- Java anonymous class new ARunnable() {...}
anonymousPCClipWavPlayer0_ (this :: PCClipWavPlayer) (anonymous_ :: ARunnable.ARunnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousPCClipWavPlayer0_run this anonymous_)
    pure anonymous_

anonymousPCClipWavPlayer0_run (this :: PCClipWavPlayer) (anonymous_ :: ARunnable.ARunnable) = ( do
                Control.Exception.handle (\(e :: JavaException) -> do
                    Control.Monad.void (PreLogUtil.putOE (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).eXCEPTION) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).pROCESS) e)
                    ) $ do
                    Control.Monad.void (PCClipWavPlayer.close2 this)
                pure ()
 ) :: IO (())

-- Java anonymous class new ARunnable() {...}
anonymousPCClipWavPlayer1_ (this :: PCClipWavPlayer) (anonymous_ :: ARunnable.ARunnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousPCClipWavPlayer1_run this anonymous_)
    pure anonymous_

anonymousPCClipWavPlayer1_run (this :: PCClipWavPlayer) (anonymous_ :: ARunnable.ARunnable) = ( do
                Control.Exception.handle (\(e :: JavaException) -> do
                    Control.Monad.void (PreLogUtil.putOE (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).eXCEPTION) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).pROCESS) e)
                    ) $ do
                    Control.Monad.void (PCClipWavPlayer.start2 this)
                pure ()
 ) :: IO (())

-- Java anonymous class new ARunnable() {...}
anonymousPCClipWavPlayer2_ (this :: PCClipWavPlayer) (anonymous_ :: ARunnable.ARunnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousPCClipWavPlayer2_run this anonymous_)
    pure anonymous_

anonymousPCClipWavPlayer2_run (this :: PCClipWavPlayer) (anonymous_ :: ARunnable.ARunnable) = ( do
                Control.Exception.handle (\(e :: JavaException) -> do
                    Control.Monad.void (PreLogUtil.putOE (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).eXCEPTION) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).pROCESS) e)
                    ) $ do
                    Control.Monad.void (PCClipWavPlayer.stop2 this)
                pure ()
 ) :: IO (())

