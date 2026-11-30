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
-- package views.admin.storefront.statistics
module StoreFrontStatisticsComponent (module StoreFrontStatisticsComponent, module HttpStoreComponentView) where

import HttpStoreComponentView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, addDomNodeInterfaces, addDomNodeInterfaces_super, addDomNodeInterfaces_impl, view, view_super, view_impl, logUtil, newStoreFrontInterface, domNodeInterface)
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
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified WeblisketSession -- same package or java.lang
import qualified StoreFrontFactory -- org.allbinary.business.context.modules.storefront.StoreFrontFactory
import qualified StoreFrontInterface -- org.allbinary.business.context.modules.storefront.StoreFrontInterface
import qualified RealTimeStoreFrontStatistics -- org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics
import qualified RealTimeStoreFrontStatisticsView -- org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView
import qualified DomNodeInterface -- org.allbinary.data.tree.dom.DomNodeInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified HttpStoreComponentView -- views.business.context.modules.storefront.HttpStoreComponentView
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data StoreFrontStatisticsComponent = StoreFrontStatisticsComponent
    { header_ :: JavaHeader
    , base :: HttpStoreComponentView.HttpStoreComponentView
    , logUtil :: IORef (LogUtil.LogUtil)
    , newStoreFrontInterface :: IORef (StoreFrontInterface.StoreFrontInterface)
    , domNodeInterface :: IORef (DomNodeInterface.DomNodeInterface)
    }

instance JavaNull StoreFrontStatisticsComponent where
    javaNull = javaNullRecord "StoreFrontStatisticsComponent"

instance JavaEquals StoreFrontStatisticsComponent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StoreFrontStatisticsComponent where
    (==) = jrecordEquals

instance JavaObjectClass StoreFrontStatisticsComponent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.admin.storefront.statistics.StoreFrontStatisticsComponent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HttpStoreComponentView.HttpStoreComponentView) a => JavaFieldOf.JFieldOf n StoreFrontStatisticsComponent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" StoreFrontStatisticsComponent a where
    jfieldOf object = object.logUtil

instance (a ~ (StoreFrontInterface.StoreFrontInterface)) => JavaFieldOf.JFieldOf "newStoreFrontInterface" StoreFrontStatisticsComponent a where
    jfieldOf object = object.newStoreFrontInterface

instance (a ~ (DomNodeInterface.DomNodeInterface)) => JavaFieldOf.JFieldOf "domNodeInterface" StoreFrontStatisticsComponent a where
    jfieldOf object = object.domNodeInterface

newRecord_ :: IO StoreFrontStatisticsComponent
newRecord_ = do
    base <- HttpStoreComponentView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    newStoreFrontInterface <- newIORef javaNull
    domNodeInterface <- newIORef javaNull
    let this = StoreFrontStatisticsComponent header_ base logUtil newStoreFrontInterface domNodeInterface
    jregisterLevel header_ this
    jregisterMethod header_ "addDomNodeInterfaces" (\() -> addDomNodeInterfaces_impl this)
    jregisterMethod header_ "view" (\() -> view_impl this)
    pure this

initFields_ :: StoreFrontStatisticsComponent -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO StoreFrontStatisticsComponent
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: StoreFrontStatisticsComponent -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        HttpStoreComponentView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).newStoreFrontInterface ((javaCast (jio (StoreFrontFactory.getInstance (jio (TransformInfoInterface.getStoreName transformInfoInterface)))) :: StoreFrontInterface.StoreFrontInterface))
        assignedValue <- (fmap (\value_ -> javaCast value_ :: DomNodeInterface.DomNodeInterface) (RealTimeStoreFrontStatisticsView.new_2 (javaCast (jio (RealTimeStoreFrontStatistics.new_1 (jget (this).newStoreFrontInterface)))) (jio (WeblisketSession.getRole ((jio (HttpStoreComponentView.getWeblisketSession this)))))))
        jset (this).domNodeInterface (assignedValue)
        pure ()


addDomNodeInterfaces :: (JavaObjectClass this_) => this_ -> IO (())
addDomNodeInterfaces object_ = jmethod object_ "addDomNodeInterfaces" (\() -> (addDomNodeInterfaces_impl (javaCast object_ :: StoreFrontStatisticsComponent))) ()

addDomNodeInterfaces_super :: (JavaObjectClass this_) => this_ -> IO (())
addDomNodeInterfaces_super object_ = (addDomNodeInterfaces_impl (javaCast object_ :: StoreFrontStatisticsComponent))

addDomNodeInterfaces_impl :: StoreFrontStatisticsComponent -> IO (())
addDomNodeInterfaces_impl this = do
        Control.Monad.void (HttpStoreComponentView.addDomNodeInterface this (javaCast (jget (this).domNodeInterface) :: DomNodeInterface.DomNodeInterface))
        pure ()


-- throws Exception
view :: (JavaObjectClass this_) => this_ -> IO (String)
view object_ = jmethod object_ "view" (\() -> (view_impl (javaCast object_ :: StoreFrontStatisticsComponent))) ()

view_super :: (JavaObjectClass this_) => this_ -> IO (String)
view_super object_ = (view_impl (javaCast object_ :: StoreFrontStatisticsComponent))

view_impl :: StoreFrontStatisticsComponent -> IO (String)
view_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).eXCEPTION) this "view()" e)
            javaThrow (e)
            ) $ do
            Control.Monad.void (StoreFrontStatisticsComponent.addDomNodeInterfaces this)
            javaReturn =<< (HttpStoreComponentView.view_super this.base)


