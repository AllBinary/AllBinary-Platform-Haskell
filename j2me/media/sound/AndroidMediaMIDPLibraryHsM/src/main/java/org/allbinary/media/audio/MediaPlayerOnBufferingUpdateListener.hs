{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module MediaPlayerOnBufferingUpdateListener where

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
import qualified PlayerListener -- javax.microedition.media.PlayerListener
import qualified MediaPlayer -- android.media.MediaPlayer
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified OnBufferingUpdateListener

default (Int, Int64, Double)

-- implements OnBufferingUpdateListener
data MediaPlayerOnBufferingUpdateListener = MediaPlayerOnBufferingUpdateListener
    { header_ :: JavaHeader
    , jouter :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    }

instance JavaNull MediaPlayerOnBufferingUpdateListener where
    javaNull = javaNullRecord "MediaPlayerOnBufferingUpdateListener"

instance JavaEquals MediaPlayerOnBufferingUpdateListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MediaPlayerOnBufferingUpdateListener where
    (==) = jrecordEquals

instance JavaObjectClass MediaPlayerOnBufferingUpdateListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.MediaPlayerOnBufferingUpdateListener"

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "jouter" MediaPlayerOnBufferingUpdateListener a where
    jfieldOf object = object.jouter

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MediaPlayerOnBufferingUpdateListener
newRecord_ = do
    header_ <- newJavaHeader
    jouter <- newIORef javaNull
    let this = MediaPlayerOnBufferingUpdateListener header_ jouter
    jregisterLevel header_ this
    OnBufferingUpdateListener.registerInterface_ header_
    jregisterMethod header_ "onBufferingUpdate" (\() -> onBufferingUpdate_impl this)
    pure this

initFields_ :: MediaPlayerOnBufferingUpdateListener -> IO ()
initFields_ this = do
    pure ()


onBufferingUpdate :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> Int -> IO (())
onBufferingUpdate object_ a1 a2 = jmethod object_ "onBufferingUpdate" (\() -> (onBufferingUpdate_impl (javaCast object_ :: MediaPlayerOnBufferingUpdateListener))) () a1 a2

onBufferingUpdate_super :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> Int -> IO (())
onBufferingUpdate_super object_ a1 a2 = (onBufferingUpdate_impl (javaCast object_ :: MediaPlayerOnBufferingUpdateListener)) a1 a2

onBufferingUpdate_impl :: MediaPlayerOnBufferingUpdateListener -> MediaPlayer.MediaPlayer -> Int -> IO (())
onBufferingUpdate_impl this mediaPlayer i = do
        pure ()

new_1 :: AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO MediaPlayerOnBufferingUpdateListener
new_1 jouter = do
    this <- newRecord_
    init_1 this jouter
    pure this

init_1 :: MediaPlayerOnBufferingUpdateListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO ()
init_1 this jouter = do
        initFields_ this
        jset (this).jouter (jouter)
        pure ()


