{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module MediaPlayerOnPreparedListener where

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
import qualified OnPreparedListener

default (Int, Int64, Double)

-- implements OnPreparedListener
data MediaPlayerOnPreparedListener = MediaPlayerOnPreparedListener
    { header_ :: JavaHeader
    , jouter :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    }

instance JavaNull MediaPlayerOnPreparedListener where
    javaNull = javaNullRecord "MediaPlayerOnPreparedListener"

instance JavaEquals MediaPlayerOnPreparedListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MediaPlayerOnPreparedListener where
    (==) = jrecordEquals

instance JavaObjectClass MediaPlayerOnPreparedListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.MediaPlayerOnPreparedListener"

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "jouter" MediaPlayerOnPreparedListener a where
    jfieldOf object = object.jouter

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MediaPlayerOnPreparedListener
newRecord_ = do
    header_ <- newJavaHeader
    jouter <- newIORef javaNull
    let this = MediaPlayerOnPreparedListener header_ jouter
    jregisterLevel header_ this
    OnPreparedListener.registerInterface_ header_
    jregisterMethod header_ "onPrepared" (\() -> onPrepared_impl this)
    pure this

initFields_ :: MediaPlayerOnPreparedListener -> IO ()
initFields_ this = do
    pure ()


onPrepared :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> IO (())
onPrepared object_ a1 = jmethod object_ "onPrepared" (\() -> (onPrepared_impl (javaCast object_ :: MediaPlayerOnPreparedListener))) () a1

onPrepared_super :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> IO (())
onPrepared_super object_ a1 = (onPrepared_impl (javaCast object_ :: MediaPlayerOnPreparedListener)) a1

onPrepared_impl :: MediaPlayerOnPreparedListener -> MediaPlayer.MediaPlayer -> IO (())
onPrepared_impl this mp = do
        pure ()

new_1 :: AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO MediaPlayerOnPreparedListener
new_1 jouter = do
    this <- newRecord_
    init_1 this jouter
    pure this

init_1 :: MediaPlayerOnPreparedListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO ()
init_1 this jouter = do
        initFields_ this
        jset (this).jouter (jouter)
        pure ()


