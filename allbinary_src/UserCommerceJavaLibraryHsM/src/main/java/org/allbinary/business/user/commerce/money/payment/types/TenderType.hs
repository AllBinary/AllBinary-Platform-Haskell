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
-- package org.allbinary.business.user.commerce.money.payment.types
module TenderType where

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

default (Int, Int64, Double)

data TenderType = TenderType
    { header_ :: JavaHeader
    , name :: IORef (String)
    }

instance JavaNull TenderType where
    javaNull = javaNullRecord "TenderType"

instance JavaEquals TenderType where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TenderType where
    (==) = jrecordEquals

instance JavaObjectClass TenderType where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.commerce.money.payment.types.TenderType"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" TenderType a where
    jfieldOf object = object.name

newRecord_ :: IO TenderType
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    let this = TenderType header_ name
    jregisterLevel header_ this
    jregisterMethod header_ "isEqual" (\() -> isEqual_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: TenderType -> IO ()
initFields_ this = do
    pure ()

new_1 :: String -> IO TenderType
new_1 name = do
    this <- newRecord_
    init_1 this name
    pure this

init_1 :: TenderType -> String -> IO ()
init_1 this name = do
        initFields_ this
        jset (this).name (name)
        pure ()


isEqual :: (JavaObjectClass this_) => this_ -> TenderType -> IO (Bool)
isEqual object_ a1 = jmethod object_ "isEqual" (\() -> (isEqual_impl (javaCast object_ :: TenderType))) () a1

isEqual_super :: (JavaObjectClass this_) => this_ -> TenderType -> IO (Bool)
isEqual_super object_ a1 = (isEqual_impl (javaCast object_ :: TenderType)) a1

isEqual_impl :: TenderType -> TenderType -> IO (Bool)
isEqual_impl this tenderType = do
    javaCatchReturn $ do
        if ((Prelude.fromEnum (Prelude.compare (jio (TenderType.toString this)) (jio (TenderType.toString tenderType))) - 1) == 0) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: TenderType))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: TenderType))

toString_impl :: TenderType -> IO (String)
toString_impl this = do
        jpure ((jget (this).name))


