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
-- package views.business.context.modules.storefront.customizer.bodies.generic
module InsertGenericBodyValidationView (module InsertGenericBodyValidationView, module GenericBodyCustomizerView) where

import GenericBodyCustomizerView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, toXmlDoc, toXmlDoc_super, toXmlDoc_impl, isValid, isValid_super, isValid_impl, validationInfo, validationInfo_super, validationInfo_impl, toValidationInfoDoc, toValidationInfoDoc_super, toValidationInfoDoc_impl, toValidationInfoNode, toValidationInfoNode_super, toValidationInfoNode_impl, view, view_super, view_impl, getTransformInfoInterface, getTransformInfoInterface_super, getTransformInfoInterface_impl, logUtil)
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
import qualified HttpStoreComponentView -- same package or java.lang
import qualified HttpComponentView -- same package or java.lang
import qualified Validation -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified DomNodeInterface -- org.allbinary.data.tree.dom.DomNodeInterface
import qualified RequestParams -- org.allbinary.logic.communication.http.request.RequestParams
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ValidationComponentInterface -- org.allbinary.logic.control.validate.ValidationComponentInterface
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified GenericBodyValidation -- org.allbinary.logic.visual.transform.template.customizer.bodies.GenericBodyValidation
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified CustomizerUtil -- views.business.context.modules.storefront.customizer.CustomizerUtil
import qualified StoreCustomizerComponentUtil -- views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified GenericBodyCustomizerView

default (Int, Int64, Double)

-- implements ValidationComponentInterface
data InsertGenericBodyValidationView = InsertGenericBodyValidationView
    { header_ :: JavaHeader
    , base :: GenericBodyCustomizerView.GenericBodyCustomizerView
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull InsertGenericBodyValidationView where
    javaNull = javaNullRecord "InsertGenericBodyValidationView"

instance JavaEquals InsertGenericBodyValidationView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InsertGenericBodyValidationView where
    (==) = jrecordEquals

instance JavaObjectClass InsertGenericBodyValidationView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.business.context.modules.storefront.customizer.bodies.generic.InsertGenericBodyValidationView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GenericBodyCustomizerView.GenericBodyCustomizerView) a => JavaFieldOf.JFieldOf n InsertGenericBodyValidationView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" InsertGenericBodyValidationView a where
    jfieldOf object = object.logUtil

newRecord_ :: IO InsertGenericBodyValidationView
newRecord_ = do
    base <- GenericBodyCustomizerView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = InsertGenericBodyValidationView header_ base logUtil
    jregisterLevel header_ this
    ValidationComponentInterface.registerInterface_ header_
    jregisterMethod header_ "toXmlDoc" (\() -> toXmlDoc_impl this)
    jregisterMethod header_ "isValid" (\() -> isValid_impl this)
    jregisterMethod header_ "validationInfo" (\() -> validationInfo_impl this)
    jregisterMethod header_ "toValidationInfoDoc" (\() -> toValidationInfoDoc_impl this)
    jregisterMethod header_ "toValidationInfoNode" (\() -> toValidationInfoNode_impl this)
    jregisterMethod header_ "view" (\() -> view_impl this)
    jregisterMethod header_ "getTransformInfoInterface" (\() -> getTransformInfoInterface_impl this)
    pure this

initFields_ :: InsertGenericBodyValidationView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO InsertGenericBodyValidationView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: InsertGenericBodyValidationView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        GenericBodyCustomizerView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        requestHashMap <- (RequestParams.toHashMap ((jio (RequestParams.new_1 (jio (GenericBodyCustomizerView.getPageContext this))))))
        assignedValue <- (GenericBodyValidation.new_1 requestHashMap)
        jset (this).base.body (assignedValue)
        pure ()


-- throws Exception
toXmlDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toXmlDoc object_ = jmethod object_ "toXmlDoc" (\() -> (toXmlDoc_impl (javaCast object_ :: InsertGenericBodyValidationView))) ()

toXmlDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toXmlDoc_super object_ = (toXmlDoc_impl (javaCast object_ :: InsertGenericBodyValidationView))

toXmlDoc_impl :: InsertGenericBodyValidationView -> IO (Document.Document)
toXmlDoc_impl this = do
        jpure (javaNull)


isValid :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid object_ = jmethod object_ "isValid" (\() -> (isValid_impl (javaCast object_ :: InsertGenericBodyValidationView))) ()

isValid_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_super object_ = (isValid_impl (javaCast object_ :: InsertGenericBodyValidationView))

isValid_impl :: InsertGenericBodyValidationView -> IO (Bool)
isValid_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to validate" this (jget ((jget (this).base.base.commonStrings)).iS_VALID) e)
            javaReturn (False)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Started Validation" this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
            isValid <- (GenericBodyValidation.isValid ((jget (this).base.body)))
            when (isValid == True) $ do
                Control.Monad.void (CustomizerUtil.insert ((jio (CustomizerUtil.getInstance))) (jio (InsertGenericBodyValidationView.getTransformInfoInterface this)) (javaCast (jget (this).base.body) :: DomNodeInterface.DomNodeInterface))
            javaReturn (isValid)


validationInfo :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo object_ = jmethod object_ "validationInfo" (\() -> (validationInfo_impl (javaCast object_ :: InsertGenericBodyValidationView))) ()

validationInfo_super :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo_super object_ = (validationInfo_impl (javaCast object_ :: InsertGenericBodyValidationView))

validationInfo_impl :: InsertGenericBodyValidationView -> IO (String)
validationInfo_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to generate validation error info" this "validationInfo()" e)
            javaReturn ("Error Getting Validation Info")
            ) $ do
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jio (GenericBodyValidation.validationInfo ((jget (this).base.body)))))
            javaReturn =<< (StringMaker.toString stringBuffer)


toValidationInfoDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc object_ = jmethod object_ "toValidationInfoDoc" (\() -> (toValidationInfoDoc_impl (javaCast object_ :: InsertGenericBodyValidationView))) ()

toValidationInfoDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc_super object_ = (toValidationInfoDoc_impl (javaCast object_ :: InsertGenericBodyValidationView))

toValidationInfoDoc_impl :: InsertGenericBodyValidationView -> IO (Document.Document)
toValidationInfoDoc_impl this = do
        jpure (javaNull)


toValidationInfoNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode object_ a1 = jmethod object_ "toValidationInfoNode" (\() -> (toValidationInfoNode_impl (javaCast object_ :: InsertGenericBodyValidationView))) () a1

toValidationInfoNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode_super object_ a1 = (toValidationInfoNode_impl (javaCast object_ :: InsertGenericBodyValidationView)) a1

toValidationInfoNode_impl :: InsertGenericBodyValidationView -> Document.Document -> IO (Node.Node)
toValidationInfoNode_impl this document = do
        jpure (javaNull)


-- throws Exception
view :: (JavaObjectClass this_) => this_ -> IO (String)
view object_ = jmethod object_ "view" (\() -> (view_impl (javaCast object_ :: InsertGenericBodyValidationView))) ()

view_super :: (JavaObjectClass this_) => this_ -> IO (String)
view_super object_ = (view_impl (javaCast object_ :: InsertGenericBodyValidationView))

view_impl :: InsertGenericBodyValidationView -> IO (String)
view_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.base.commonStrings)).eXCEPTION) this "view()" e)
            javaThrow (e)
            ) $ do
            javaReturn =<< (StoreCustomizerComponentUtil.generate_j2 ((jio (StoreCustomizerComponentUtil.getInstance))) (jget (this).base.base.base.abeClientInformation) (jio (InsertGenericBodyValidationView.getTransformInfoInterface this)))


-- throws Exception
getTransformInfoInterface :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface object_ = jmethod object_ "getTransformInfoInterface" (\() -> (getTransformInfoInterface_impl (javaCast object_ :: InsertGenericBodyValidationView))) ()

getTransformInfoInterface_super :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_super object_ = (getTransformInfoInterface_impl (javaCast object_ :: InsertGenericBodyValidationView))

getTransformInfoInterface_impl :: InsertGenericBodyValidationView -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_impl this = do
        (GenericBodyCustomizerView.getTransformInfoInterface_super this.base)


