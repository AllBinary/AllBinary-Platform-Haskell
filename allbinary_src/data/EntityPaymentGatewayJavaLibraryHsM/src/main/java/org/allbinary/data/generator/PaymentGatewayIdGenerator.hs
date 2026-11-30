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
-- package org.allbinary.data.generator
module PaymentGatewayIdGenerator (module PaymentGatewayIdGenerator, module UniqueIdGenerator) where

import UniqueIdGenerator hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, iDFILE)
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
import qualified PATH_GLOBALS -- org.allbinary.globals.PATH_GLOBALS
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified UniqueIdGenerator

default (Int, Int64, Double)

data PaymentGatewayIdGenerator = PaymentGatewayIdGenerator
    { header_ :: JavaHeader
    , base :: UniqueIdGenerator.UniqueIdGenerator
    , iDFILE :: IORef (String)
    }

instance JavaNull PaymentGatewayIdGenerator where
    javaNull = javaNullRecord "PaymentGatewayIdGenerator"

instance JavaEquals PaymentGatewayIdGenerator where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PaymentGatewayIdGenerator where
    (==) = jrecordEquals

instance JavaObjectClass PaymentGatewayIdGenerator where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.generator.PaymentGatewayIdGenerator"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (UniqueIdGenerator.UniqueIdGenerator) a => JavaFieldOf.JFieldOf n PaymentGatewayIdGenerator a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iDFILE" PaymentGatewayIdGenerator a where
    jfieldOf object = object.iDFILE

newRecord_ :: IO PaymentGatewayIdGenerator
newRecord_ = do
    base <- UniqueIdGenerator.newRecord_
    let header_ = base.header_
    iDFILE <- newIORef ""
    let this = PaymentGatewayIdGenerator header_ base iDFILE
    jregisterLevel header_ this
    pure this

initFields_ :: PaymentGatewayIdGenerator -> IO ()
initFields_ this = do
    jset this.iDFILE ("paymentgatewayId")
    pure ()

new_ :: IO PaymentGatewayIdGenerator
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PaymentGatewayIdGenerator -> IO ()
init_ this = do
        UniqueIdGenerator.init_ this.base
        initFields_ this
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jio (URLGLOBALS.getMainPath)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (PATH_GLOBALS.getInstance))).iNIT_PATH))
        Control.Monad.void (StringMaker.append stringBuffer (jget (this).iDFILE))
        Control.Monad.void (StringMaker.append stringBuffer (UniqueIdGenerator.eXT))
        Control.Monad.void (UniqueIdGenerator.setFile_super this.base (jio (StringMaker.toString stringBuffer)) (jget (this).iDFILE))
        pure ()


