{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.graphics.displayable.screen
module WebCommandProcessor where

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
import qualified AboutCommandProcessor -- same package or java.lang
import qualified ClassLoader -- same package or java.lang
import qualified Context -- android.content.Context
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Command -- javax.microedition.lcdui.Command
import qualified CommandListener -- javax.microedition.lcdui.CommandListener
import qualified Intent -- android.content.Intent
import qualified TsUtil -- org.allbinary.TsUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data WebCommandProcessor = WebCommandProcessor
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , aboutCommandProcessor :: IORef (AboutCommandProcessor.AboutCommandProcessor)
    , wEB_VIEW_ACTIVITY :: IORef (String)
    , list :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull WebCommandProcessor where
    javaNull = javaNullRecord "WebCommandProcessor"

instance JavaEquals WebCommandProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq WebCommandProcessor where
    (==) = jrecordEquals

instance JavaObjectClass WebCommandProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.displayable.screen.WebCommandProcessor"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" WebCommandProcessor a where
    jfieldOf object = object.logUtil

instance (a ~ (AboutCommandProcessor.AboutCommandProcessor)) => JavaFieldOf.JFieldOf "aboutCommandProcessor" WebCommandProcessor a where
    jfieldOf object = object.aboutCommandProcessor

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wEB_VIEW_ACTIVITY" WebCommandProcessor a where
    jfieldOf object = object.wEB_VIEW_ACTIVITY

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "list" WebCommandProcessor a where
    jfieldOf object = object.list

instance_ :: WebCommandProcessor
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO WebCommandProcessor
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    aboutCommandProcessor <- newIORef javaNull
    wEB_VIEW_ACTIVITY <- newIORef ""
    list <- newIORef javaNull
    let this = WebCommandProcessor header_ logUtil aboutCommandProcessor wEB_VIEW_ACTIVITY list
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: WebCommandProcessor -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.aboutCommandProcessor =<< (AboutCommandProcessor.getInstance)
    jset this.wEB_VIEW_ACTIVITY ("org.allbinary.android.activity.WebViewActivity")
    jset this.list =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_ :: IO WebCommandProcessor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: WebCommandProcessor -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (WebCommandProcessor)
getInstance = do
        jpure (WebCommandProcessor.instance_)


process :: (JavaObjectClass this_) => this_ -> CommandListener.CommandListener -> Command.Command -> Canvas.Canvas -> IO (())
process object_ a1 a2 a3 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: WebCommandProcessor))) () a1 a2 a3

process_super :: (JavaObjectClass this_) => this_ -> CommandListener.CommandListener -> Command.Command -> Canvas.Canvas -> IO (())
process_super object_ a1 a2 a3 = (process_impl (javaCast object_ :: WebCommandProcessor)) a1 a2 a3

process_impl :: WebCommandProcessor -> CommandListener.CommandListener -> Command.Command -> Canvas.Canvas -> IO (())
process_impl this midletCommandListener command canvas = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "process" e)
            ) $ do
            context <- jpure ((javaCast (jio (AboutCommandProcessor.getContext ((jget (this).aboutCommandProcessor)))) :: Context.Context))
            intent <- (Intent.new_2 context (jio (ClassLoader.loadClass ((jio (TsUtil.getClassClassLoader ((jio (TsUtil.getInstance))) this))) (jget (this).wEB_VIEW_ACTIVITY))))
            Control.Monad.void (Intent.putExtra intent (jget ((jget (this).aboutCommandProcessor)).uRL) (javaCast (jio (BasicArrayList.removeAt ((jget (this).list)) 0)) :: String))
            Control.Monad.void (Intent.setFlags intent (Intent.fLAG_ACTIVITY_NEW_TASK))
            Control.Monad.void (Context.startActivity context intent)
        pure ()


