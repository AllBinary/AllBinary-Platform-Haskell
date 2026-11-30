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
-- package admin.taghelpers
module BasketHelper (module BasketHelper, module TagHelper) where

import TagHelper hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, isBasketEmpty, isBasketEmpty_super, isBasketEmpty_impl, logUtil, weblisketSession, storeFrontInterface, propertiesHashMap, pageContext, mAX)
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
import qualified BasicArrayList -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified OrderInterface -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified StoreFrontData -- org.allbinary.business.context.modules.storefront.StoreFrontData
import qualified StoreFrontFactory -- org.allbinary.business.context.modules.storefront.StoreFrontFactory
import qualified StoreFrontInterface -- org.allbinary.business.context.modules.storefront.StoreFrontInterface
import qualified BasketInterface -- org.allbinary.business.user.commerce.inventory.basket.BasketInterface
import qualified WeblisketSession -- org.allbinary.logic.communication.http.request.session.WeblisketSession
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified TagHelper

default (Int, Int64, Double)

data BasketHelper = BasketHelper
    { header_ :: JavaHeader
    , base :: TagHelper.TagHelper
    , logUtil :: IORef (LogUtil.LogUtil)
    , weblisketSession :: IORef (WeblisketSession.WeblisketSession)
    , storeFrontInterface :: IORef (StoreFrontInterface.StoreFrontInterface)
    , propertiesHashMap :: IORef (HashMap.HashMap)
    , pageContext :: IORef (PageContext.PageContext)
    , mAX :: IORef (Int)
    }

instance JavaNull BasketHelper where
    javaNull = javaNullRecord "BasketHelper"

instance JavaEquals BasketHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasketHelper where
    (==) = jrecordEquals

instance JavaObjectClass BasketHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.BasketHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TagHelper.TagHelper) a => JavaFieldOf.JFieldOf n BasketHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BasketHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (WeblisketSession.WeblisketSession)) => JavaFieldOf.JFieldOf "weblisketSession" BasketHelper a where
    jfieldOf object = object.weblisketSession

instance (a ~ (StoreFrontInterface.StoreFrontInterface)) => JavaFieldOf.JFieldOf "storeFrontInterface" BasketHelper a where
    jfieldOf object = object.storeFrontInterface

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "propertiesHashMap" BasketHelper a where
    jfieldOf object = object.propertiesHashMap

instance (a ~ (PageContext.PageContext)) => JavaFieldOf.JFieldOf "pageContext" BasketHelper a where
    jfieldOf object = object.pageContext

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "mAX" BasketHelper a where
    jfieldOf object = object.mAX

newRecord_ :: IO BasketHelper
newRecord_ = do
    base <- TagHelper.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    weblisketSession <- newIORef javaNull
    storeFrontInterface <- newIORef javaNull
    propertiesHashMap <- newIORef javaNull
    pageContext <- newIORef javaNull
    mAX <- newIORef 0
    let this = BasketHelper header_ base logUtil weblisketSession storeFrontInterface propertiesHashMap pageContext mAX
    jregisterLevel header_ this
    jregisterMethod header_ "isBasketEmpty" (\() -> isBasketEmpty_impl this)
    pure this

initFields_ :: BasketHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.mAX (200)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO BasketHelper
new_2 hashMap pageContext = do
    this <- newRecord_
    init_2 this hashMap pageContext
    pure this

init_2 :: BasketHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this hashMap pageContext = do
        TagHelper.init_ this.base
        initFields_ this
        jset (this).propertiesHashMap (hashMap)
        jset (this).pageContext (pageContext)
        storeName <- jpure ((javaCast (jio (HashMap.get ((jget (this).propertiesHashMap)) (jget ((jio (StoreFrontData.getInstance))).nAME))) :: String))
        when (storeName /= javaNull) $ do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: StoreFrontInterface.StoreFrontInterface) (StoreFrontFactory.getInstance storeName))
            jset (this).storeFrontInterface (assignedValue)
        assignedValue <- (WeblisketSession.new_2 hashMap pageContext)
        jset (this).weblisketSession (assignedValue)
        pure ()


isBasketEmpty :: (JavaObjectClass this_) => this_ -> IO (Bool)
isBasketEmpty object_ = jmethod object_ "isBasketEmpty" (\() -> (isBasketEmpty_impl (javaCast object_ :: BasketHelper))) ()

isBasketEmpty_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isBasketEmpty_super object_ = (isBasketEmpty_impl (javaCast object_ :: BasketHelper))

isBasketEmpty_impl :: BasketHelper -> IO (Bool)
isBasketEmpty_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "isBasketEmpty()" e)
            javaReturn (True)
            ) $ do
            basket <- (OrderInterface.getBasket ((jio (WeblisketSession.getOrder ((jget (this).weblisketSession))))))
            if ((jio (BasketInterface.getNumberOfItems basket)) <= 0) then do
                javaReturn (True)
            else do
                javaReturn (False)


