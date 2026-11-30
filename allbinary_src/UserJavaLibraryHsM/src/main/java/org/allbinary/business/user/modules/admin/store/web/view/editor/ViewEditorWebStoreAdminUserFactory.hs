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
-- package org.allbinary.business.user.modules.admin.store.web.view.editor
module ViewEditorWebStoreAdminUserFactory where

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
import qualified ViewEditorWebStoreAdminUser -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified UserFactoryInterface -- org.allbinary.business.user.UserFactoryInterface
import qualified UserInterface -- org.allbinary.business.user.UserInterface

default (Int, Int64, Double)

-- implements UserFactoryInterface
data ViewEditorWebStoreAdminUserFactory = ViewEditorWebStoreAdminUserFactory
    { header_ :: JavaHeader
    }

instance JavaNull ViewEditorWebStoreAdminUserFactory where
    javaNull = javaNullRecord "ViewEditorWebStoreAdminUserFactory"

instance JavaEquals ViewEditorWebStoreAdminUserFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ViewEditorWebStoreAdminUserFactory where
    (==) = jrecordEquals

instance JavaObjectClass ViewEditorWebStoreAdminUserFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ViewEditorWebStoreAdminUserFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = ViewEditorWebStoreAdminUserFactory header_
    jregisterLevel header_ this
    UserFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance" (\() -> getInstance_j0_impl this)
    jregisterMethod header_ "getInstance_1" (\() -> getInstance_j1_impl this)
    pure this

initFields_ :: ViewEditorWebStoreAdminUserFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO ViewEditorWebStoreAdminUserFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ViewEditorWebStoreAdminUserFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance_j0 :: (JavaObjectClass this_) => this_ -> IO (UserInterface.UserInterface)
getInstance_j0 object_ = jmethod object_ "getInstance" (\() -> (getInstance_j0_impl (javaCast object_ :: ViewEditorWebStoreAdminUserFactory))) ()

getInstance_j0_super :: (JavaObjectClass this_) => this_ -> IO (UserInterface.UserInterface)
getInstance_j0_super object_ = (getInstance_j0_impl (javaCast object_ :: ViewEditorWebStoreAdminUserFactory))

getInstance_j0_impl :: ViewEditorWebStoreAdminUserFactory -> IO (UserInterface.UserInterface)
getInstance_j0_impl this = do
        (fmap (\value_ -> javaCast value_ :: UserInterface.UserInterface) (ViewEditorWebStoreAdminUser.new_))


-- throws Exception
getInstance_j1 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (UserInterface.UserInterface)
getInstance_j1 object_ a1 = jmethod object_ "getInstance_1" (\() -> (getInstance_j1_impl (javaCast object_ :: ViewEditorWebStoreAdminUserFactory))) () a1

getInstance_j1_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (UserInterface.UserInterface)
getInstance_j1_super object_ a1 = (getInstance_j1_impl (javaCast object_ :: ViewEditorWebStoreAdminUserFactory)) a1

getInstance_j1_impl :: ViewEditorWebStoreAdminUserFactory -> HashMap.HashMap -> IO (UserInterface.UserInterface)
getInstance_j1_impl this hashMap = do
        (fmap (\value_ -> javaCast value_ :: UserInterface.UserInterface) (ViewEditorWebStoreAdminUser.new_1 hashMap))

-- The Java overloads of getInstance by their parameter count
class JArity_ViewEditorWebStoreAdminUserFactory_getInstance f_ where
    getInstance :: f_
instance (JavaObjectClass this_, r_ ~ (UserInterface.UserInterface)) => JArity_ViewEditorWebStoreAdminUserFactory_getInstance (this_ -> IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), r_ ~ (UserInterface.UserInterface)) => JArity_ViewEditorWebStoreAdminUserFactory_getInstance (this_ -> a1 -> IO r_) where
    getInstance = getInstance_j1


