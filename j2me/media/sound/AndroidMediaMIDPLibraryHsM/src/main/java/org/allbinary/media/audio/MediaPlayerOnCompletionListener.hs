{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module MediaPlayerOnCompletionListener where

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
import qualified OnCompletionListener

default (Int, Int64, Double)

-- implements OnCompletionListener
data MediaPlayerOnCompletionListener = MediaPlayerOnCompletionListener
    { header_ :: JavaHeader
    , jouter :: IORef (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)
    }

instance JavaNull MediaPlayerOnCompletionListener where
    javaNull = javaNullRecord "MediaPlayerOnCompletionListener"

instance JavaEquals MediaPlayerOnCompletionListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MediaPlayerOnCompletionListener where
    (==) = jrecordEquals

instance JavaObjectClass MediaPlayerOnCompletionListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.MediaPlayerOnCompletionListener"

instance (a ~ (AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener)) => JavaFieldOf.JFieldOf "jouter" MediaPlayerOnCompletionListener a where
    jfieldOf object = object.jouter

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MediaPlayerOnCompletionListener
newRecord_ = do
    header_ <- newJavaHeader
    jouter <- newIORef javaNull
    let this = MediaPlayerOnCompletionListener header_ jouter
    jregisterLevel header_ this
    OnCompletionListener.registerInterface_ header_
    jregisterMethod header_ "onCompletion" (\() -> onCompletion_impl this)
    pure this

initFields_ :: MediaPlayerOnCompletionListener -> IO ()
initFields_ this = do
    pure ()


onCompletion :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> IO (())
onCompletion object_ a1 = jmethod object_ "onCompletion" (\() -> (onCompletion_impl (javaCast object_ :: MediaPlayerOnCompletionListener))) () a1

onCompletion_super :: (JavaObjectClass this_) => this_ -> MediaPlayer.MediaPlayer -> IO (())
onCompletion_super object_ a1 = (onCompletion_impl (javaCast object_ :: MediaPlayerOnCompletionListener)) a1

onCompletion_impl :: MediaPlayerOnCompletionListener -> MediaPlayer.MediaPlayer -> IO (())
onCompletion_impl this mp = do
        pure ()

new_1 :: AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO MediaPlayerOnCompletionListener
new_1 jouter = do
    this <- newRecord_
    init_1 this jouter
    pure this

init_1 :: MediaPlayerOnCompletionListener -> AndroidMediaPlayerWrapperListener.AndroidMediaPlayerWrapperListener -> IO ()
init_1 this jouter = do
        initFields_ this
        jset (this).jouter (jouter)
        pure ()


