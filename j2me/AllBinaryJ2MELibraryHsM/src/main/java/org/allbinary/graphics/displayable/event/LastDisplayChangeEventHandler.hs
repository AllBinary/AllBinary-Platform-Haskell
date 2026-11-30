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
-- package org.allbinary.graphics.displayable.event
module LastDisplayChangeEventHandler (module LastDisplayChangeEventHandler, module BasicEventHandler) where

import BasicEventHandler hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, process, process_super, process_impl, sINGLETON)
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
import qualified DisplayChangeEventListener -- same package or java.lang
import qualified DisplayChangeEvent -- same package or java.lang
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface
import qualified BasicEventHandler -- org.allbinary.logic.util.event.handler.BasicEventHandler

default (Int, Int64, Double)

data LastDisplayChangeEventHandler = LastDisplayChangeEventHandler
    { header_ :: JavaHeader
    , base :: BasicEventHandler.BasicEventHandler
    }

instance JavaNull LastDisplayChangeEventHandler where
    javaNull = javaNullRecord "LastDisplayChangeEventHandler"

instance JavaEquals LastDisplayChangeEventHandler where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq LastDisplayChangeEventHandler where
    (==) = jrecordEquals

instance JavaObjectClass LastDisplayChangeEventHandler where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicEventHandler.BasicEventHandler) a => JavaFieldOf.JFieldOf n LastDisplayChangeEventHandler a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

sINGLETON :: LastDisplayChangeEventHandler
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((new_))

newRecord_ :: IO LastDisplayChangeEventHandler
newRecord_ = do
    base <- BasicEventHandler.newRecord_
    let header_ = base.header_
    let this = LastDisplayChangeEventHandler header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: LastDisplayChangeEventHandler -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (LastDisplayChangeEventHandler)
getInstance = do
        jpure (LastDisplayChangeEventHandler.sINGLETON)

new_ :: IO LastDisplayChangeEventHandler
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: LastDisplayChangeEventHandler -> IO ()
init_ this = do
        BasicEventHandler.init_ this.base
        initFields_ this
        pure ()
        pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> EventListenerInterface.EventListenerInterface -> IO (())
process object_ a1 a2 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: LastDisplayChangeEventHandler))) () a1 a2

process_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> EventListenerInterface.EventListenerInterface -> IO (())
process_super object_ a1 a2 = (process_impl (javaCast object_ :: LastDisplayChangeEventHandler)) a1 a2

process_impl :: LastDisplayChangeEventHandler -> AllBinaryEventObject.AllBinaryEventObject -> EventListenerInterface.EventListenerInterface -> IO (())
process_impl this eventObject eventListenerInterface = do
        displayChangeEventListener <- jpure (((javaCast eventListenerInterface :: DisplayChangeEventListener.DisplayChangeEventListener)))
        Control.Monad.void (DisplayChangeEventListener.onDisplayChangeEvent displayChangeEventListener (javaCast eventObject :: DisplayChangeEvent.DisplayChangeEvent))
        pure ()


