{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
module MusicManagerPlayerListener where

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
import qualified MusicManager -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified ARunnable -- org.allbinary.thread.ARunnable
import qualified Player -- javax.microedition.media.Player
import qualified PlayerListener -- javax.microedition.media.PlayerListener
import qualified AvianUtil -- org.allbinary.AvianUtil
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified NoSound -- org.allbinary.media.audio.NoSound
import qualified PlayerStateUtil -- org.allbinary.media.audio.PlayerStateUtil
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil

default (Int, Int64, Double)

-- implements PlayerListener
data MusicManagerPlayerListener = MusicManagerPlayerListener
    { header_ :: JavaHeader
    , jouter :: IORef (MusicManager.MusicManager)
    , musicManager :: IORef (MusicManager.MusicManager)
    }

instance JavaNull MusicManagerPlayerListener where
    javaNull = javaNullRecord "MusicManagerPlayerListener"

instance JavaEquals MusicManagerPlayerListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MusicManagerPlayerListener where
    (==) = jrecordEquals

instance JavaObjectClass MusicManagerPlayerListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.music.MusicManagerPlayerListener"

instance (a ~ (MusicManager.MusicManager)) => JavaFieldOf.JFieldOf "jouter" MusicManagerPlayerListener a where
    jfieldOf object = object.jouter

instance (a ~ (MusicManager.MusicManager)) => JavaFieldOf.JFieldOf "musicManager" MusicManagerPlayerListener a where
    jfieldOf object = object.musicManager

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MusicManagerPlayerListener
newRecord_ = do
    header_ <- newJavaHeader
    jouter <- newIORef javaNull
    musicManager <- newIORef javaNull
    let this = MusicManagerPlayerListener header_ jouter musicManager
    jregisterLevel header_ this
    PlayerListener.registerInterface_ header_
    jregisterMethod header_ "playerUpdate" (\() -> playerUpdate_impl this)
    pure this

initFields_ :: MusicManagerPlayerListener -> IO ()
initFields_ this = do
    pure ()

new_2 :: MusicManager.MusicManager -> MusicManager.MusicManager -> IO MusicManagerPlayerListener
new_2 jouter musicManager = do
    this <- newRecord_
    init_2 this jouter musicManager
    pure this

init_2 :: MusicManagerPlayerListener -> MusicManager.MusicManager -> MusicManager.MusicManager -> IO ()
init_2 this jouter musicManager = do
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).musicManager (musicManager)
        pure ()


playerUpdate :: (JavaObjectClass this_, JavaObjectClass o3) => this_ -> Player.Player -> String -> o3 -> IO (())
playerUpdate object_ a1 a2 a3 = jmethod object_ "playerUpdate" (\() -> (playerUpdate_impl (javaCast object_ :: MusicManagerPlayerListener))) () a1 a2 (jtoObject a3)

playerUpdate_super :: (JavaObjectClass this_, JavaObjectClass o3) => this_ -> Player.Player -> String -> o3 -> IO (())
playerUpdate_super object_ a1 a2 a3 = (playerUpdate_impl (javaCast object_ :: MusicManagerPlayerListener)) a1 a2 (jtoObject a3)

playerUpdate_impl :: MusicManagerPlayerListener -> Player.Player -> String -> JavaObject -> IO (())
playerUpdate_impl this player event eventDataObject_ = do
        let eventData = jtoObject eventDataObject_
        Control.Monad.void (PreLogUtil.put event this (jget ((jget ((jget (this).musicManager)).commonStrings)).pROCESS))
        when (((event == PlayerListener.eND_OF_MEDIA) || (event == PlayerListener.sTOPPED)) || (event == PlayerListener.cLOSED)) $ do
            Control.Monad.void (MusicManager.reset ((jget (this).musicManager)))
        pure ()


