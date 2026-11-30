{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module MediaPlayerOnErrorListener where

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
import qualified OnErrorListener

default (Int, Int64, Double)

-- implements OnErrorListener
data MediaPlayerOnErrorListener = MediaPlayerOnErrorListener
    { header_ :: JavaHeader
    , jouter :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    }

instance JavaNull MediaPlayerOnErrorListener where
    javaNull = javaNullRecord "MediaPlayerOnErrorListener"

instance JavaEquals MediaPlayerOnErrorListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MediaPlayerOnErrorListener where
    (==) = jrecordEquals

instance JavaObjectClass MediaPlayerOnErrorListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.MediaPlayerOnErrorListener"

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "jouter" MediaPlayerOnErrorListener a where
    jfieldOf object = object.jouter

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MediaPlayerOnErrorListener
newRecord_ = do
    header_ <- newJavaHeader
    jouter <- newIORef javaNull
    let this = MediaPlayerOnErrorListener header_ jouter
    jregisterLevel header_ this
    OnErrorListener.registerInterface_ header_
    jregisterMethod header_ "onError" (\() -> onError_impl this)
    pure this

initFields_ :: MediaPlayerOnErrorListener -> IO ()
initFields_ this = do
    pure ()


onError :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> Int -> Int -> IO (Bool)
onError object_ a1 a2 a3 = jmethod object_ "onError" (\() -> (onError_impl (javaCast object_ :: MediaPlayerOnErrorListener))) () a1 a2 a3

onError_super :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> Int -> Int -> IO (Bool)
onError_super object_ a1 a2 a3 = (onError_impl (javaCast object_ :: MediaPlayerOnErrorListener)) a1 a2 a3

onError_impl :: MediaPlayerOnErrorListener -> MediaPlayer.MediaPlayer -> Int -> Int -> IO (Bool)
onError_impl this mp what extra = do
        jpure (False)

new_1 :: AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO MediaPlayerOnErrorListener
new_1 jouter = do
    this <- newRecord_
    init_1 this jouter
    pure this

init_1 :: MediaPlayerOnErrorListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO ()
init_1 this jouter = do
        initFields_ this
        jset (this).jouter (jouter)
        pure ()


