{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2003 AllBinary 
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
-- package org.allbinary.game.layer.capital.event
module CapitalEventHandlerFactory where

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
import qualified CapitalEventHandler -- same package or java.lang
import qualified Group -- org.allbinary.game.identification.Group

default (Int, Int64, Double)

data CapitalEventHandlerFactory = CapitalEventHandlerFactory
    { header_ :: JavaHeader
    }

instance JavaNull CapitalEventHandlerFactory where
    javaNull = javaNullRecord "CapitalEventHandlerFactory"

instance JavaEquals CapitalEventHandlerFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CapitalEventHandlerFactory where
    (==) = jrecordEquals

instance JavaObjectClass CapitalEventHandlerFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory"

capitalEventHandlerArray :: JavaArray (CapitalEventHandler.CapitalEventHandler)
capitalEventHandlerArray = (jnewArray (10) javaNull)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CapitalEventHandlerFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = CapitalEventHandlerFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: CapitalEventHandlerFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO CapitalEventHandlerFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CapitalEventHandlerFactory -> IO ()
init_ this = do
    initFields_ this


-- Java static initializer: runs once, on the first use of the class or when the main program calls it
staticInit_ :: IO ()
staticInit_ = do
    known_ <- readIORef staticInitDone_
    if known_ then pure () else do
        done_ <- atomicModifyIORef' staticInitDone_ (\done -> (True, done))
        if done_ then pure () else staticInitBody_

staticInitDone_ :: IORef Bool
{-# NOINLINE staticInitDone_ #-}
staticInitDone_ = unsafePerformIO (newIORef False)

-- Java static initializer: run once by staticInit_
staticInitBody_ :: IO ()
staticInitBody_ = do
        staticInit_
        forM_ [((jlength CapitalEventHandlerFactory.capitalEventHandlerArray) - 1), ((jlength CapitalEventHandlerFactory.capitalEventHandlerArray) - 1) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (CapitalEventHandler.new_)
            jsetIndex CapitalEventHandlerFactory.capitalEventHandlerArray (index) (assignedValue)
        pure ()


getInstance :: Group.Group -> IO (CapitalEventHandler.CapitalEventHandler)
getInstance groupInterface = do
        staticInit_
        groupId <- jpure ((Prelude.fromIntegral (jio (Group.getGroupId groupInterface)) :: Int))
        jpure ((jindex CapitalEventHandlerFactory.capitalEventHandlerArray (groupId)))


removeAll :: IO (())
removeAll = do
        staticInit_
        forM_ [((jlength CapitalEventHandlerFactory.capitalEventHandlerArray) - 1), ((jlength CapitalEventHandlerFactory.capitalEventHandlerArray) - 1) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (CapitalEventHandler.removeAllListeners ((jindex CapitalEventHandlerFactory.capitalEventHandlerArray (index))))
        pure ()


