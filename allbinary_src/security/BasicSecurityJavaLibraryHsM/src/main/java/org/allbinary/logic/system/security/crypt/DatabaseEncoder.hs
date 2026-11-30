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
-- package org.allbinary.logic.system.security.crypt
module DatabaseEncoder where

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
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified Tokenizer -- org.allbinary.logic.string.tokens.Tokenizer
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD

default (Int, Int64, Double)

data DatabaseEncoder = DatabaseEncoder
    { header_ :: JavaHeader
    }

instance JavaNull DatabaseEncoder where
    javaNull = javaNullRecord "DatabaseEncoder"

instance JavaEquals DatabaseEncoder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DatabaseEncoder where
    (==) = jrecordEquals

instance JavaObjectClass DatabaseEncoder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.security.crypt.DatabaseEncoder"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO DatabaseEncoder
newRecord_ = do
    header_ <- newJavaHeader
    let this = DatabaseEncoder header_
    jregisterLevel header_ this
    pure this

initFields_ :: DatabaseEncoder -> IO ()
initFields_ this = do
    pure ()

new_ :: IO DatabaseEncoder
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DatabaseEncoder -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


encode :: JavaArray (Int8) -> IO (String)
encode value = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (PreLogUtil.putOE (jget (commonStrings).eXCEPTION) "DatabaseEncoder" "decode" e)
            javaReturn ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            ) $ do
            array <- jpure (value)
            stringBuffer <- (StringMaker.new_)
            forM_ [0 .. (jlength array) - 1] $ \index -> javaIteration (pure ()) $ do
                Control.Monad.void (StringMaker.append stringBuffer (javaToString (Prelude.fromIntegral ((jindex array (index))) :: Int8)))
                when (index < ((jlength array) - 1)) $ do
                    Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (CommonSeps.getInstance))).sPACE))
            javaReturn =<< (StringMaker.toString stringBuffer)


decode :: String -> IO (JavaArray (Int8))
decode value = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (PreLogUtil.putSE (jget (commonStrings).eXCEPTION) "DatabaseEncoder" "decode" e)
            javaReturn ((jget ((jio (NullUtil.getInstance))).nULL_BYTE_ARRAY))
            ) $ do
            tokenizer <- (Tokenizer.new_1 (jget ((jio (CommonSeps.getInstance))).sPACE))
            vector <- (Tokenizer.getTokensFromString tokenizer value (javaCast (jio (BasicArrayListD.new_))))
            size <- (BasicArrayList.size vector)
            decode <- jpure ((jnewArray (size) 0 :: JavaArray (Int8)))
            byteOfData <- newIORef =<< jpure ("")
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                jset byteOfData ((javaCast (jindex ((jget (vector).objectArray)) (index)) :: String))
                assignedValue <- (jparseByte (jget byteOfData))
                jsetIndex decode (index) (assignedValue)
            javaReturn (decode)


