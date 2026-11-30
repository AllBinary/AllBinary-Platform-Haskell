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
-- package org.allbinary.business.user.modules.customer.affiliate
module AffiliateUser (module AffiliateUser, module User) where

import User hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, validateSession, validateSession_super, validateSession_impl, updateSession, updateSession_super, updateSession_impl, isSessionValid, isSessionValid_super, isSessionValid_impl, affiliateSales)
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
import qualified HashMap -- java.util.HashMap
import qualified AffiliateSales -- org.allbinary.business.advertisement.affiliate.sales.AffiliateSales
import qualified User -- org.allbinary.business.user.modules.User
import qualified WeblisketSessionInterface -- org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface

default (Int, Int64, Double)

data AffiliateUser = AffiliateUser
    { header_ :: JavaHeader
    , base :: User.User
    , affiliateSales :: IORef (AffiliateSales.AffiliateSales)
    }

instance JavaNull AffiliateUser where
    javaNull = javaNullRecord "AffiliateUser"

instance JavaEquals AffiliateUser where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AffiliateUser where
    (==) = jrecordEquals

instance JavaObjectClass AffiliateUser where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.modules.customer.affiliate.AffiliateUser"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (User.User) a => JavaFieldOf.JFieldOf n AffiliateUser a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (AffiliateSales.AffiliateSales)) => JavaFieldOf.JFieldOf "affiliateSales" AffiliateUser a where
    jfieldOf object = object.affiliateSales

newRecord_ :: IO AffiliateUser
newRecord_ = do
    base <- User.newRecord_
    let header_ = base.header_
    affiliateSales <- newIORef javaNull
    let this = AffiliateUser header_ base affiliateSales
    jregisterLevel header_ this
    jregisterMethod header_ "validateSession" (\() -> validateSession_impl this)
    jregisterMethod header_ "updateSession" (\() -> updateSession_impl this)
    jregisterMethod header_ "isSessionValid" (\() -> isSessionValid_impl this)
    pure this

initFields_ :: AffiliateUser -> IO ()
initFields_ this = do
    pure ()

new_ :: IO AffiliateUser
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AffiliateUser -> IO ()
init_ this = do
        User.init_ this.base
        initFields_ this
        pure () -- super(...) is in the record above
        assignedValue <- (AffiliateSales.new_)
        jset (this).affiliateSales (assignedValue)
        pure ()

new_1 :: HashMap.HashMap -> IO AffiliateUser
new_1 userHashMap = do
    this <- newRecord_
    init_1 this userHashMap
    pure this

init_1 :: AffiliateUser -> HashMap.HashMap -> IO ()
init_1 this userHashMap = do
        User.init_1 this.base (userHashMap)
        initFields_ this
        pure () -- super(...) is in the record above
        assignedValue <- (AffiliateSales.new_)
        jset (this).affiliateSales (assignedValue)
        pure ()


validateSession :: (JavaObjectClass this_) => this_ -> WeblisketSessionInterface.WeblisketSessionInterface -> IO (())
validateSession object_ a1 = jmethod object_ "validateSession" (\() -> (validateSession_impl (javaCast object_ :: AffiliateUser))) () a1

validateSession_super :: (JavaObjectClass this_) => this_ -> WeblisketSessionInterface.WeblisketSessionInterface -> IO (())
validateSession_super object_ a1 = (validateSession_impl (javaCast object_ :: AffiliateUser)) a1

validateSession_impl :: AffiliateUser -> WeblisketSessionInterface.WeblisketSessionInterface -> IO (())
validateSession_impl this weblisketSession = do
        Control.Monad.void (User.validateSession_super this.base weblisketSession)
        Control.Monad.void (AffiliateUser.updateSession this weblisketSession)
        pure ()


updateSession :: (JavaObjectClass this_) => this_ -> WeblisketSessionInterface.WeblisketSessionInterface -> IO (())
updateSession object_ a1 = jmethod object_ "updateSession" (\() -> (updateSession_impl (javaCast object_ :: AffiliateUser))) () a1

updateSession_super :: (JavaObjectClass this_) => this_ -> WeblisketSessionInterface.WeblisketSessionInterface -> IO (())
updateSession_super object_ a1 = (updateSession_impl (javaCast object_ :: AffiliateUser)) a1

updateSession_impl :: AffiliateUser -> WeblisketSessionInterface.WeblisketSessionInterface -> IO (())
updateSession_impl this weblisketSession = do
        Control.Monad.void (WeblisketSessionInterface.setStoreName weblisketSession (jio (User.getPermissions this)))
        pure ()


isSessionValid :: (JavaObjectClass this_) => this_ -> IO (Bool)
isSessionValid object_ = jmethod object_ "isSessionValid" (\() -> (isSessionValid_impl (javaCast object_ :: AffiliateUser))) ()

isSessionValid_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isSessionValid_super object_ = (isSessionValid_impl (javaCast object_ :: AffiliateUser))

isSessionValid_impl :: AffiliateUser -> IO (Bool)
isSessionValid_impl this = do
        (AffiliateSales.isValid ((jget (this).affiliateSales)))


