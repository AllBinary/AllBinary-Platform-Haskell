{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module AndroidMediaPlayerOnPreparedListener (module AndroidMediaPlayerOnPreparedListener, module MediaPlayerOnPreparedListener) where

import MediaPlayerOnPreparedListener hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, onPrepared, onPrepared_super, onPrepared_impl, jouter, oN_PREPARE, androidMediaPlayerWrapperListener)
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
import qualified BasicPlayer -- same package or java.lang
import qualified PlayerListener -- javax.microedition.media.PlayerListener
import qualified MediaPlayer -- android.media.MediaPlayer
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified MediaPlayerOnPreparedListener

default (Int, Int64, Double)

data AndroidMediaPlayerOnPreparedListener = AndroidMediaPlayerOnPreparedListener
    { header_ :: JavaHeader
    , base :: MediaPlayerOnPreparedListener.MediaPlayerOnPreparedListener
    , jouter :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    , oN_PREPARE :: IORef (String)
    , androidMediaPlayerWrapperListener :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    }

instance JavaNull AndroidMediaPlayerOnPreparedListener where
    javaNull = javaNullRecord "AndroidMediaPlayerOnPreparedListener"

instance JavaEquals AndroidMediaPlayerOnPreparedListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AndroidMediaPlayerOnPreparedListener where
    (==) = jrecordEquals

instance JavaObjectClass AndroidMediaPlayerOnPreparedListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.AndroidMediaPlayerOnPreparedListener"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (MediaPlayerOnPreparedListener.MediaPlayerOnPreparedListener) a => JavaFieldOf.JFieldOf n AndroidMediaPlayerOnPreparedListener a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "jouter" AndroidMediaPlayerOnPreparedListener a where
    jfieldOf object = object.jouter

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oN_PREPARE" AndroidMediaPlayerOnPreparedListener a where
    jfieldOf object = object.oN_PREPARE

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "androidMediaPlayerWrapperListener" AndroidMediaPlayerOnPreparedListener a where
    jfieldOf object = object.androidMediaPlayerWrapperListener

newRecord_ :: IO AndroidMediaPlayerOnPreparedListener
newRecord_ = do
    base <- MediaPlayerOnPreparedListener.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    oN_PREPARE <- newIORef ""
    androidMediaPlayerWrapperListener <- newIORef javaNull
    let this = AndroidMediaPlayerOnPreparedListener header_ base jouter oN_PREPARE androidMediaPlayerWrapperListener
    jregisterLevel header_ this
    jregisterMethod header_ "onPrepared" (\() -> onPrepared_impl this)
    pure this

initFields_ :: AndroidMediaPlayerOnPreparedListener -> IO ()
initFields_ this = do
    jset this.oN_PREPARE ("onPrepare()")
    pure ()

new_2 :: AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO AndroidMediaPlayerOnPreparedListener
new_2 jouter androidMediaPlayerWrapperListener = do
    this <- newRecord_
    init_2 this jouter androidMediaPlayerWrapperListener
    pure this

init_2 :: AndroidMediaPlayerOnPreparedListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO ()
init_2 this jouter androidMediaPlayerWrapperListener = do
        MediaPlayerOnPreparedListener.init_1 this.base (jouter)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        jset (this).androidMediaPlayerWrapperListener (androidMediaPlayerWrapperListener)
        pure ()


onPrepared :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> IO (())
onPrepared object_ a1 = jmethod object_ "onPrepared" (\() -> (onPrepared_impl (javaCast object_ :: AndroidMediaPlayerOnPreparedListener))) () a1

onPrepared_super :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> IO (())
onPrepared_super object_ a1 = (onPrepared_impl (javaCast object_ :: AndroidMediaPlayerOnPreparedListener)) a1

onPrepared_impl :: AndroidMediaPlayerOnPreparedListener -> MediaPlayer.MediaPlayer -> IO (())
onPrepared_impl this mp = do
        logUtil <- (LogUtil.getInstance)
        commonStrings <- (CommonStrings.getInstance)
        Control.Monad.void (LogUtil.putF logUtil (jget (commonStrings).sTART) this (jget (this).oN_PREPARE))
        Control.Monad.void (AndroidMediaPlayerWrapper.update ((jget ((jget (this).androidMediaPlayerWrapperListener)).androidMediaPlayerWrapper)) (PlayerListener.dEVICE_AVAILABLE))
        pure ()


