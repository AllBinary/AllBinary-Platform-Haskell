{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.android
module MakeToast where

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
import qualified Context -- android.content.Context
import qualified View -- android.view.View
import qualified Toast -- android.widget.Toast
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Runnable

default (Int, Int64, Double)

-- implements Runnable
data MakeToast = MakeToast
    { header_ :: JavaHeader
    , context :: IORef (Context.Context)
    , string :: IORef (String)
    , time :: IORef (Int)
    }

instance JavaNull MakeToast where
    javaNull = javaNullRecord "MakeToast"

instance JavaEquals MakeToast where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MakeToast where
    (==) = jrecordEquals

instance JavaObjectClass MakeToast where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.android.MakeToast"

instance (a ~ (Context.Context)) => JavaFieldOf.JFieldOf "context" MakeToast a where
    jfieldOf object = object.context

instance (a ~ (String)) => JavaFieldOf.JFieldOf "string" MakeToast a where
    jfieldOf object = object.string

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "time" MakeToast a where
    jfieldOf object = object.time

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MakeToast
newRecord_ = do
    header_ <- newJavaHeader
    context <- newIORef javaNull
    string <- newIORef ""
    time <- newIORef 0
    let this = MakeToast header_ context string time
    jregisterLevel header_ this
    Runnable.registerInterface_ header_
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: MakeToast -> IO ()
initFields_ this = do
    pure ()

new_3 :: Context.Context -> String -> Int -> IO MakeToast
new_3 context string time = do
    this <- newRecord_
    init_3 this context string time
    pure this

init_3 :: MakeToast -> Context.Context -> String -> Int -> IO ()
init_3 this context string time = do
        initFields_ this
        jset (this).context (context)
        jset (this).string (string)
        jset (this).time (time)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: MakeToast))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: MakeToast))

run_impl :: MakeToast -> IO (())
run_impl this = do
        logUtil <- (LogUtil.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) this (jget (commonStrings).rUN) e)
            ) $ do
            Control.Monad.void (Toast.show ((jio (Toast.makeText (jget (this).context) (jget (this).string) (jget (this).time)))))
        pure ()


