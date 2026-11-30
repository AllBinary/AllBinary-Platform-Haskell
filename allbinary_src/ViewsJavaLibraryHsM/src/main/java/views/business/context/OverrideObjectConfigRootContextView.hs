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
-- package views.business.context
module OverrideObjectConfigRootContextView (module OverrideObjectConfigRootContextView, module HttpStoreComponentView) where

import HttpStoreComponentView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, view, view_super, view_impl, logUtil)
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
import qualified AbeClientInformationInterface -- same package or java.lang
import qualified HttpComponentView -- same package or java.lang
import qualified TransformInfo -- same package or java.lang
import qualified TransformInfoObjectConfigAndManipulatorFactoryBase -- same package or java.lang
import qualified XmlDocumentHelper -- org.allbinary.data.tree.dom.document.XmlDocumentHelper
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified TransformFactory -- org.allbinary.logic.visual.transform.TransformFactory
import qualified TransformInterface -- org.allbinary.logic.visual.transform.TransformInterface
import qualified GeneratorTransformInfoData -- org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData
import qualified RootTransformInfoData -- org.allbinary.logic.visual.transform.info.RootTransformInfoData
import qualified TransformInfoHttp -- org.allbinary.logic.visual.transform.info.TransformInfoHttp
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified TransformInfoObjectConfigAndManipulatorFactory -- org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory
import qualified TransformInfoObjectConfigInterface -- org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface
import qualified TransformTemplateInterface -- org.allbinary.logic.visual.transform.template.TransformTemplateInterface
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified Document -- org.w3c.dom.Document
import qualified HttpStoreComponentView -- views.business.context.modules.storefront.HttpStoreComponentView
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data OverrideObjectConfigRootContextView = OverrideObjectConfigRootContextView
    { header_ :: JavaHeader
    , base :: HttpStoreComponentView.HttpStoreComponentView
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull OverrideObjectConfigRootContextView where
    javaNull = javaNullRecord "OverrideObjectConfigRootContextView"

instance JavaEquals OverrideObjectConfigRootContextView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OverrideObjectConfigRootContextView where
    (==) = jrecordEquals

instance JavaObjectClass OverrideObjectConfigRootContextView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.business.context.OverrideObjectConfigRootContextView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HttpStoreComponentView.HttpStoreComponentView) a => JavaFieldOf.JFieldOf n OverrideObjectConfigRootContextView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" OverrideObjectConfigRootContextView a where
    jfieldOf object = object.logUtil

newRecord_ :: IO OverrideObjectConfigRootContextView
newRecord_ = do
    base <- HttpStoreComponentView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = OverrideObjectConfigRootContextView header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "view" (\() -> view_impl this)
    pure this

initFields_ :: OverrideObjectConfigRootContextView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO OverrideObjectConfigRootContextView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: OverrideObjectConfigRootContextView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        HttpStoreComponentView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("View Name: " ++ (jio (TransformInfoInterface.getName transformInfoInterface))) this "OverrideObjectRootContextView()")
        pure ()


-- throws Exception
view :: (JavaObjectClass this_) => this_ -> IO (String)
view object_ = jmethod object_ "view" (\() -> (view_impl (javaCast object_ :: OverrideObjectConfigRootContextView))) ()

view_super :: (JavaObjectClass this_) => this_ -> IO (String)
view_super object_ = (view_impl (javaCast object_ :: OverrideObjectConfigRootContextView))

view_impl :: OverrideObjectConfigRootContextView -> IO (String)
view_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).eXCEPTION) this "view()" e)
            javaThrow (e)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("View Name: " ++ (jio (TransformInfoInterface.getName ((jio (HttpStoreComponentView.getTransformInfoInterface this)))))) this "view()")
            rootTransformInfoInterface <- jpure ((javaCast (jio (TransformInfoHttp.new_1 (javaCast (jio (HttpStoreComponentView.getTransformInfoInterface this)) :: TransformInfoHttp.TransformInfoHttp))) :: TransformInfoInterface.TransformInfoInterface))
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jio (TransformInfoInterface.getStoreName ((jio (HttpStoreComponentView.getTransformInfoInterface this))))))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (CommonSeps.getInstance))).sPACE))
            nameStart <- (StringMaker.toString stringBuffer)
            if ((jstringIndexOf (jio (TransformInfoInterface.getName ((jio (HttpStoreComponentView.getTransformInfoInterface this))))) (GeneratorTransformInfoData.nAME) 0) > 0) then do
                Control.Monad.void (TransformInfoInterface.setName rootTransformInfoInterface (nameStart ++ GeneratorTransformInfoData.nAME))
            else if ((jstringIndexOf (jio (TransformInfoInterface.getName ((jio (HttpStoreComponentView.getTransformInfoInterface this))))) (RootTransformInfoData.nAME) 0) > 0) then do
                Control.Monad.void (TransformInfoInterface.setName rootTransformInfoInterface (nameStart ++ RootTransformInfoData.nAME))
            else do
                javaThrow ((JavaException "Exception" "Override Currently Not Supported"))
            overrideObjectConfigDocument <- (TransformInfoObjectConfigInterface.toXmlDoc ((jio (TransformInfoInterface.getObjectConfigInterface ((jio (HttpStoreComponentView.getTransformInfoInterface this)))))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Retrieved OverrideObjectConfig: " ++ (jio (XmlDocumentHelper.toString overrideObjectConfigDocument))) this "view()")
            transformFactory <- (TransformFactory.getInstance_j0)
            rootComponentInterface <- (fmap (\value_ -> javaCast value_ :: TransformInterface.TransformInterface) (TransformFactory.getInstance_j3 transformFactory (jget (this).base.base.abeClientInformation) (jio (TransformInfoInterface.getName rootTransformInfoInterface)) rootTransformInfoInterface))
            transformTemplateInterface <- jpure ((javaCast rootComponentInterface :: TransformTemplateInterface.TransformTemplateInterface))
            componentInterface <- (fmap (\value_ -> javaCast value_ :: TransformInterface.TransformInterface) (TransformFactory.getInstance_j3 transformFactory (jget (this).base.base.abeClientInformation) (jio (TransformTemplateInterface.getName transformTemplateInterface)) (jio (TransformInterface.getTransformInfoInterface rootComponentInterface))))
            transformInfoObjectConfigInterface <- (fmap (\value_ -> javaCast value_ :: TransformInfoObjectConfigInterface.TransformInfoObjectConfigInterface) (TransformInfoObjectConfigAndManipulatorFactory.getInstance_j3 ((jio (TransformInfoObjectConfigAndManipulatorFactory.getInstance_j0))) (jget (this).base.base.abeClientInformation) (jio (TransformInterface.getTransformInfoInterface componentInterface)) overrideObjectConfigDocument))
            Control.Monad.void (TransformInfoInterface.setObjectConfigInterface ((jio (TransformInterface.getTransformInfoInterface componentInterface))) transformInfoObjectConfigInterface)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Set OverrideObjectConfig: " ++ (jio (TransformInfoObjectConfigInterface.toString ((jio (TransformInfoInterface.getObjectConfigInterface ((jio (TransformInterface.getTransformInfoInterface componentInterface))))))))) this "view()")
            javaReturn =<< (TransformInterface.view componentInterface)


