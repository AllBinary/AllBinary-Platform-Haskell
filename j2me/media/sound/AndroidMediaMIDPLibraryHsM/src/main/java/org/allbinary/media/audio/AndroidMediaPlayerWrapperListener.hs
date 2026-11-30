{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module AndroidMediaPlayerWrapperListener where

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
import qualified AndroidMediaPlayerWrapper -- same package or java.lang
import qualified OnBufferingUpdateListener -- same package or java.lang
import qualified OnPreparedListener -- same package or java.lang
import qualified OnErrorListener -- same package or java.lang
import qualified OnCompletionListener -- same package or java.lang
import qualified MediaPlayerOnBufferingUpdateListener -- same package or java.lang
import qualified AndroidMediaPlayerOnBufferingUpdateListener -- same package or java.lang
import qualified MediaPlayerOnPreparedListener -- same package or java.lang
import qualified AndroidMediaPlayerOnPreparedListener -- same package or java.lang
import qualified MediaPlayerOnErrorListener -- same package or java.lang
import qualified AndroidMediaPlayerOnErrorListener -- same package or java.lang
import qualified MediaPlayerOnCompletionListener -- same package or java.lang
import qualified AndroidMediaPlayerOnCompletionListener -- same package or java.lang
import qualified BasicPlayer -- same package or java.lang
import qualified PlayerListener -- javax.microedition.media.PlayerListener
import qualified MediaPlayer -- android.media.MediaPlayer
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data AndroidMediaPlayerWrapperListener = AndroidMediaPlayerWrapperListener
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , androidMediaPlayerWrapper :: IORef (AndroidMediaPlayerWrapper.AndroidMediaPlayerWrapper)
    , mOnBufferingUpdateListener :: IORef (OnBufferingUpdateListener.OnBufferingUpdateListener)
    , mOnPreparedListener :: IORef (OnPreparedListener.OnPreparedListener)
    , mOnErrorListener :: IORef (OnErrorListener.OnErrorListener)
    , mOnCompletionListener :: IORef (OnCompletionListener.OnCompletionListener)
    }

instance JavaNull AndroidMediaPlayerWrapperListener where
    javaNull = javaNullRecord "AndroidMediaPlayerWrapperListener"

instance JavaEquals AndroidMediaPlayerWrapperListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AndroidMediaPlayerWrapperListener where
    (==) = jrecordEquals

instance JavaObjectClass AndroidMediaPlayerWrapperListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AndroidMediaPlayerWrapperListener a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" AndroidMediaPlayerWrapperListener a where
    jfieldOf object = object.commonStrings

instance (a ~ (AndroidMediaPlayerWrapper.AndroidMediaPlayerWrapper)) => JavaFieldOf.JFieldOf "androidMediaPlayerWrapper" AndroidMediaPlayerWrapperListener a where
    jfieldOf object = object.androidMediaPlayerWrapper

instance (a ~ (OnBufferingUpdateListener.OnBufferingUpdateListener)) => JavaFieldOf.JFieldOf "mOnBufferingUpdateListener" AndroidMediaPlayerWrapperListener a where
    jfieldOf object = object.mOnBufferingUpdateListener

instance (a ~ (OnPreparedListener.OnPreparedListener)) => JavaFieldOf.JFieldOf "mOnPreparedListener" AndroidMediaPlayerWrapperListener a where
    jfieldOf object = object.mOnPreparedListener

instance (a ~ (OnErrorListener.OnErrorListener)) => JavaFieldOf.JFieldOf "mOnErrorListener" AndroidMediaPlayerWrapperListener a where
    jfieldOf object = object.mOnErrorListener

instance (a ~ (OnCompletionListener.OnCompletionListener)) => JavaFieldOf.JFieldOf "mOnCompletionListener" AndroidMediaPlayerWrapperListener a where
    jfieldOf object = object.mOnCompletionListener

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AndroidMediaPlayerWrapperListener
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    androidMediaPlayerWrapper <- newIORef javaNull
    mOnBufferingUpdateListener <- newIORef javaNull
    mOnPreparedListener <- newIORef javaNull
    mOnErrorListener <- newIORef javaNull
    mOnCompletionListener <- newIORef javaNull
    let this = AndroidMediaPlayerWrapperListener header_ logUtil commonStrings androidMediaPlayerWrapper mOnBufferingUpdateListener mOnPreparedListener mOnErrorListener mOnCompletionListener
    jregisterLevel header_ this
    pure this

initFields_ :: AndroidMediaPlayerWrapperListener -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.androidMediaPlayerWrapper (AndroidMediaPlayerWrapper.nULL_ANDROID_MEDIA_PLAYER_WRAPPER)
    jset this.mOnBufferingUpdateListener =<< (fmap (\value_ -> javaCast value_ :: OnBufferingUpdateListener.OnBufferingUpdateListener) (AndroidMediaPlayerOnBufferingUpdateListener.new_2 this this))
    jset this.mOnPreparedListener =<< (fmap (\value_ -> javaCast value_ :: OnPreparedListener.OnPreparedListener) (AndroidMediaPlayerOnPreparedListener.new_2 this this))
    jset this.mOnErrorListener =<< (fmap (\value_ -> javaCast value_ :: OnErrorListener.OnErrorListener) (AndroidMediaPlayerOnErrorListener.new_2 this this))
    jset this.mOnCompletionListener =<< (fmap (\value_ -> javaCast value_ :: OnCompletionListener.OnCompletionListener) (AndroidMediaPlayerOnCompletionListener.new_2 this this))
    pure ()

new_1 :: AndroidMediaPlayerWrapper.AndroidMediaPlayerWrapper -> IO AndroidMediaPlayerWrapperListener
new_1 androidMediaPlayerWrapper = do
    this <- newRecord_
    init_1 this androidMediaPlayerWrapper
    pure this

init_1 :: AndroidMediaPlayerWrapperListener -> AndroidMediaPlayerWrapper.AndroidMediaPlayerWrapper -> IO ()
init_1 this androidMediaPlayerWrapper = do
        initFields_ this
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            jset (this).androidMediaPlayerWrapper (androidMediaPlayerWrapper)
            mediaPlayer <- (AndroidMediaPlayerWrapper.getMediaPlayer androidMediaPlayerWrapper)
            Control.Monad.void (MediaPlayer.setOnCompletionListener mediaPlayer (jget (this).mOnCompletionListener))
            Control.Monad.void (MediaPlayer.setOnBufferingUpdateListener mediaPlayer (jget (this).mOnBufferingUpdateListener))
            Control.Monad.void (MediaPlayer.setOnPreparedListener mediaPlayer (jget (this).mOnPreparedListener))
            Control.Monad.void (MediaPlayer.setOnErrorListener mediaPlayer (jget (this).mOnErrorListener))
        pure ()

-- Java nested class MediaPlayerOnBufferingUpdateListener: move it to its own module MediaPlayerOnBufferingUpdateListener
-- Java nested class MediaPlayerOnPreparedListener: move it to its own module MediaPlayerOnPreparedListener
-- Java nested class MediaPlayerOnErrorListener: move it to its own module MediaPlayerOnErrorListener
-- Java nested class MediaPlayerOnCompletionListener: move it to its own module MediaPlayerOnCompletionListener
-- Java nested class AndroidMediaPlayerOnBufferingUpdateListener: move it to its own module AndroidMediaPlayerOnBufferingUpdateListener
-- Java nested class AndroidMediaPlayerOnPreparedListener: move it to its own module AndroidMediaPlayerOnPreparedListener
-- Java nested class AndroidMediaPlayerOnErrorListener: move it to its own module AndroidMediaPlayerOnErrorListener
-- Java nested class AndroidMediaPlayerOnCompletionListener: move it to its own module AndroidMediaPlayerOnCompletionListener

