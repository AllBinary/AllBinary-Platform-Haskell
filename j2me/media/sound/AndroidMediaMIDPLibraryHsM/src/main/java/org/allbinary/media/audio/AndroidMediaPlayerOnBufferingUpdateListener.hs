{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module AndroidMediaPlayerOnBufferingUpdateListener (module AndroidMediaPlayerOnBufferingUpdateListener, module MediaPlayerOnBufferingUpdateListener) where

import MediaPlayerOnBufferingUpdateListener hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, onBufferingUpdate, onBufferingUpdate_super, onBufferingUpdate_impl, jouter, oN_BUFFERING_UPDATE, androidMediaPlayerWrapperListener)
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
import qualified AndroidMediaPlayerWrapperListener -- same package or java.lang
import qualified AndroidMediaPlayerWrapper -- same package or java.lang
import qualified PlayerListener -- javax.microedition.media.PlayerListener
import qualified MediaPlayer -- android.media.MediaPlayer
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified MediaPlayerOnBufferingUpdateListener

default (Int, Int64, Double)

data AndroidMediaPlayerOnBufferingUpdateListener = AndroidMediaPlayerOnBufferingUpdateListener
    { header_ :: JavaHeader
    , base :: MediaPlayerOnBufferingUpdateListener.MediaPlayerOnBufferingUpdateListener
    , jouter :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    , oN_BUFFERING_UPDATE :: IORef (String)
    , androidMediaPlayerWrapperListener :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    }

instance JavaNull AndroidMediaPlayerOnBufferingUpdateListener where
    javaNull = javaNullRecord "AndroidMediaPlayerOnBufferingUpdateListener"

instance JavaEquals AndroidMediaPlayerOnBufferingUpdateListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AndroidMediaPlayerOnBufferingUpdateListener where
    (==) = jrecordEquals

instance JavaObjectClass AndroidMediaPlayerOnBufferingUpdateListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.AndroidMediaPlayerOnBufferingUpdateListener"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (MediaPlayerOnBufferingUpdateListener.MediaPlayerOnBufferingUpdateListener) a => JavaFieldOf.JFieldOf n AndroidMediaPlayerOnBufferingUpdateListener a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "jouter" AndroidMediaPlayerOnBufferingUpdateListener a where
    jfieldOf object = object.jouter

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oN_BUFFERING_UPDATE" AndroidMediaPlayerOnBufferingUpdateListener a where
    jfieldOf object = object.oN_BUFFERING_UPDATE

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "androidMediaPlayerWrapperListener" AndroidMediaPlayerOnBufferingUpdateListener a where
    jfieldOf object = object.androidMediaPlayerWrapperListener

newRecord_ :: IO AndroidMediaPlayerOnBufferingUpdateListener
newRecord_ = do
    base <- MediaPlayerOnBufferingUpdateListener.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    oN_BUFFERING_UPDATE <- newIORef ""
    androidMediaPlayerWrapperListener <- newIORef javaNull
    let this = AndroidMediaPlayerOnBufferingUpdateListener header_ base jouter oN_BUFFERING_UPDATE androidMediaPlayerWrapperListener
    jregisterLevel header_ this
    jregisterMethod header_ "onBufferingUpdate" (\() -> onBufferingUpdate_impl this)
    pure this

initFields_ :: AndroidMediaPlayerOnBufferingUpdateListener -> IO ()
initFields_ this = do
    jset this.oN_BUFFERING_UPDATE ("onBufferingUpdate()")
    pure ()

new_2 :: AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO AndroidMediaPlayerOnBufferingUpdateListener
new_2 jouter androidMediaPlayerWrapperListener = do
    this <- newRecord_
    init_2 this jouter androidMediaPlayerWrapperListener
    pure this

init_2 :: AndroidMediaPlayerOnBufferingUpdateListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO ()
init_2 this jouter androidMediaPlayerWrapperListener = do
        MediaPlayerOnBufferingUpdateListener.init_1 this.base (jouter)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        jset (this).androidMediaPlayerWrapperListener (androidMediaPlayerWrapperListener)
        pure ()


onBufferingUpdate :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> Int -> IO (())
onBufferingUpdate object_ a1 a2 = jmethod object_ "onBufferingUpdate" (\() -> (onBufferingUpdate_impl (javaCast object_ :: AndroidMediaPlayerOnBufferingUpdateListener))) () a1 a2

onBufferingUpdate_super :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> Int -> IO (())
onBufferingUpdate_super object_ a1 a2 = (onBufferingUpdate_impl (javaCast object_ :: AndroidMediaPlayerOnBufferingUpdateListener)) a1 a2

onBufferingUpdate_impl :: AndroidMediaPlayerOnBufferingUpdateListener -> MediaPlayer.MediaPlayer -> Int -> IO (())
onBufferingUpdate_impl this mediaPlayer i = do
        logUtil <- (LogUtil.getInstance)
        Control.Monad.void (LogUtil.putF logUtil (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.new_))) "Update buffer: "))) i))) "%"))))) this (jget (this).oN_BUFFERING_UPDATE))
        Control.Monad.void (AndroidMediaPlayerWrapper.update ((jget ((jget (this).androidMediaPlayerWrapperListener)).androidMediaPlayerWrapper)) (PlayerListener.dEVICE_UNAVAILABLE))
        pure ()


