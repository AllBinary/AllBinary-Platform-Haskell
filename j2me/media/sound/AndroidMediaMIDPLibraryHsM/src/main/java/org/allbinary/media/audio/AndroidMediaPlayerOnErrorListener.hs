{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module AndroidMediaPlayerOnErrorListener (module AndroidMediaPlayerOnErrorListener, module MediaPlayerOnErrorListener) where

import MediaPlayerOnErrorListener hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, onError, onError_super, onError_impl, jouter, oN_ERROR, androidMediaPlayerWrapperListener)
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
import qualified MediaPlayerOnErrorListener

default (Int, Int64, Double)

data AndroidMediaPlayerOnErrorListener = AndroidMediaPlayerOnErrorListener
    { header_ :: JavaHeader
    , base :: MediaPlayerOnErrorListener.MediaPlayerOnErrorListener
    , jouter :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    , oN_ERROR :: IORef (String)
    , androidMediaPlayerWrapperListener :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    }

instance JavaNull AndroidMediaPlayerOnErrorListener where
    javaNull = javaNullRecord "AndroidMediaPlayerOnErrorListener"

instance JavaEquals AndroidMediaPlayerOnErrorListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AndroidMediaPlayerOnErrorListener where
    (==) = jrecordEquals

instance JavaObjectClass AndroidMediaPlayerOnErrorListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.AndroidMediaPlayerOnErrorListener"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (MediaPlayerOnErrorListener.MediaPlayerOnErrorListener) a => JavaFieldOf.JFieldOf n AndroidMediaPlayerOnErrorListener a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "jouter" AndroidMediaPlayerOnErrorListener a where
    jfieldOf object = object.jouter

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oN_ERROR" AndroidMediaPlayerOnErrorListener a where
    jfieldOf object = object.oN_ERROR

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "androidMediaPlayerWrapperListener" AndroidMediaPlayerOnErrorListener a where
    jfieldOf object = object.androidMediaPlayerWrapperListener

newRecord_ :: IO AndroidMediaPlayerOnErrorListener
newRecord_ = do
    base <- MediaPlayerOnErrorListener.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    oN_ERROR <- newIORef ""
    androidMediaPlayerWrapperListener <- newIORef javaNull
    let this = AndroidMediaPlayerOnErrorListener header_ base jouter oN_ERROR androidMediaPlayerWrapperListener
    jregisterLevel header_ this
    jregisterMethod header_ "onError" (\() -> onError_impl this)
    pure this

initFields_ :: AndroidMediaPlayerOnErrorListener -> IO ()
initFields_ this = do
    jset this.oN_ERROR ("onError()")
    pure ()

new_2 :: AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO AndroidMediaPlayerOnErrorListener
new_2 jouter androidMediaPlayerWrapperListener = do
    this <- newRecord_
    init_2 this jouter androidMediaPlayerWrapperListener
    pure this

init_2 :: AndroidMediaPlayerOnErrorListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO ()
init_2 this jouter androidMediaPlayerWrapperListener = do
        MediaPlayerOnErrorListener.init_1 this.base (jouter)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        jset (this).androidMediaPlayerWrapperListener (androidMediaPlayerWrapperListener)
        pure ()


onError :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> Int -> Int -> IO (Bool)
onError object_ a1 a2 a3 = jmethod object_ "onError" (\() -> (onError_impl (javaCast object_ :: AndroidMediaPlayerOnErrorListener))) () a1 a2 a3

onError_super :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> Int -> Int -> IO (Bool)
onError_super object_ a1 a2 a3 = (onError_impl (javaCast object_ :: AndroidMediaPlayerOnErrorListener)) a1 a2 a3

onError_impl :: AndroidMediaPlayerOnErrorListener -> MediaPlayer.MediaPlayer -> Int -> Int -> IO (Bool)
onError_impl this mp what extra = do
        logUtil <- (LogUtil.getInstance)
        Control.Monad.void (LogUtil.putF logUtil (jio (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jio (CommonLabels.getInstance))).sTART_LABEL)))) "What: "))) what))) " Extra: "))) extra))))) this (jget (this).oN_ERROR))
        Control.Monad.void (AndroidMediaPlayerWrapper.update ((jget ((jget (this).androidMediaPlayerWrapperListener)).androidMediaPlayerWrapper)) (PlayerListener.eRROR))
        jpure (True)


