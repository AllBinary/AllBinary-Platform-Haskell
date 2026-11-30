{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.graphics.j2me
module GraphicsException (module GraphicsException, module Exception) where

import Exception hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, logUtil, guiLog, new_3_overload1, init_3_overload1, new_3_overload2, init_3_overload2)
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
import qualified Any -- same package or java.lang
import qualified GuiLog -- org.allbinary.logic.communication.log.GuiLog
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Exception

default (Int, Int64, Double)

data GraphicsException = GraphicsException
    { header_ :: JavaHeader
    , base :: Exception.Exception
    , logUtil :: IORef (LogUtil.LogUtil)
    , guiLog :: IORef (GuiLog.GuiLog)
    }

instance JavaNull GraphicsException where
    javaNull = javaNullRecord "GraphicsException"

instance JavaEquals GraphicsException where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GraphicsException where
    (==) = jrecordEquals

instance JavaObjectClass GraphicsException where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.j2me.GraphicsException"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Exception.Exception) a => JavaFieldOf.JFieldOf n GraphicsException a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GraphicsException a where
    jfieldOf object = object.logUtil

instance (a ~ (GuiLog.GuiLog)) => JavaFieldOf.JFieldOf "guiLog" GraphicsException a where
    jfieldOf object = object.guiLog

newRecord_ :: IO GraphicsException
newRecord_ = do
    base <- Exception.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    guiLog <- newIORef javaNull
    let this = GraphicsException header_ base logUtil guiLog
    jregisterLevel header_ this
    pure this

initFields_ :: GraphicsException -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.guiLog =<< (GuiLog.getInstance)
    pure ()

-- Java overloaded constructors with 3 parameters: call the overload for the types of the arguments
new_3 :: (JavaObjectClass o2) => String -> o2 -> String -> IO GraphicsException
new_3 a1 a2 a3
    | jisInstanceOf a2 (javaNull :: String) = new_3_overload2 a1 (javaCast a2 :: String) a3
    | otherwise = new_3_overload1 a1 a2 a3

init_3 :: (JavaObjectClass o2) => GraphicsException -> String -> o2 -> String -> IO ()
init_3 this a1 a2 a3
    | jisInstanceOf a2 (javaNull :: String) = init_3_overload2 this a1 (javaCast a2 :: String) a3
    | otherwise = init_3_overload1 this a1 a2 a3


new_3_overload1 :: (JavaObjectClass o2) => String -> o2 -> String -> IO GraphicsException
new_3_overload1 msg objObject_ method = do
    this <- newRecord_
    init_3_overload1 this msg objObject_ method
    pure this

init_3_overload1 :: (JavaObjectClass o2) => GraphicsException -> String -> o2 -> String -> IO ()
init_3_overload1 this msg objObject_ method = do
        let obj = jtoObject objObject_
        Exception.init_1 this.base (msg)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Exception.handle (\(e :: JavaException) -> do
            pure ()
            ) $ do
            Control.Monad.void (GuiLog.showDialog ((jget (this).guiLog)) msg)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) msg obj method this)
        pure ()

new_3_overload2 :: String -> String -> String -> IO GraphicsException
new_3_overload2 msg className method = do
    this <- newRecord_
    init_3_overload2 this msg className method
    pure this

init_3_overload2 :: GraphicsException -> String -> String -> String -> IO ()
init_3_overload2 this msg className method = do
        Exception.init_1 this.base (msg)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Exception.handle (\(e :: JavaException) -> do
            pure ()
            ) $ do
            Control.Monad.void (GuiLog.showDialog ((jget (this).guiLog)) msg)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) msg className method this)
        pure ()


