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
-- package views.admin.storefront
module AddValidationStoreFrontView (module AddValidationStoreFrontView, module HttpContextView) where

import HttpContextView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, isValid, isValid_super, isValid_impl, getStoreViewsPath, getStoreViewsPath_super, getStoreViewsPath_impl, validationInfo, validationInfo_super, validationInfo_impl, toValidationInfoDoc, toValidationInfoDoc_super, toValidationInfoDoc_impl, toValidationInfoNode, toValidationInfoNode_super, toValidationInfoNode_impl, view, view_super, view_impl, getTransformInfoInterface, getTransformInfoInterface_super, getTransformInfoInterface_impl, logUtil, newStoreFrontInterface)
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
import qualified PageContext -- same package or java.lang
import qualified WeblisketSession -- same package or java.lang
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified StoreFront -- org.allbinary.business.context.modules.storefront.StoreFront
import qualified StoreFrontFactory -- org.allbinary.business.context.modules.storefront.StoreFrontFactory
import qualified StoreFrontInterface -- org.allbinary.business.context.modules.storefront.StoreFrontInterface
import qualified FREEBLISKET_PATH_GLOBALS -- org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ValidationComponentInterface -- org.allbinary.logic.control.validate.ValidationComponentInterface
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified HttpContextView -- views.business.context.HttpContextView
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified ValidationOnlyTempUtil -- views.ValidationOnlyTempUtil

default (Int, Int64, Double)

-- implements ValidationComponentInterface
data AddValidationStoreFrontView = AddValidationStoreFrontView
    { header_ :: JavaHeader
    , base :: HttpContextView.HttpContextView
    , logUtil :: IORef (LogUtil.LogUtil)
    , newStoreFrontInterface :: IORef (StoreFrontInterface.StoreFrontInterface)
    }

instance JavaNull AddValidationStoreFrontView where
    javaNull = javaNullRecord "AddValidationStoreFrontView"

instance JavaEquals AddValidationStoreFrontView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AddValidationStoreFrontView where
    (==) = jrecordEquals

instance JavaObjectClass AddValidationStoreFrontView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.admin.storefront.AddValidationStoreFrontView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HttpContextView.HttpContextView) a => JavaFieldOf.JFieldOf n AddValidationStoreFrontView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AddValidationStoreFrontView a where
    jfieldOf object = object.logUtil

instance (a ~ (StoreFrontInterface.StoreFrontInterface)) => JavaFieldOf.JFieldOf "newStoreFrontInterface" AddValidationStoreFrontView a where
    jfieldOf object = object.newStoreFrontInterface

newRecord_ :: IO AddValidationStoreFrontView
newRecord_ = do
    base <- HttpContextView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    newStoreFrontInterface <- newIORef javaNull
    let this = AddValidationStoreFrontView header_ base logUtil newStoreFrontInterface
    jregisterLevel header_ this
    ValidationComponentInterface.registerInterface_ header_
    jregisterMethod header_ "isValid" (\() -> isValid_impl this)
    jregisterMethod header_ "getStoreViewsPath" (\() -> getStoreViewsPath_impl this)
    jregisterMethod header_ "validationInfo" (\() -> validationInfo_impl this)
    jregisterMethod header_ "toValidationInfoDoc" (\() -> toValidationInfoDoc_impl this)
    jregisterMethod header_ "toValidationInfoNode" (\() -> toValidationInfoNode_impl this)
    jregisterMethod header_ "view" (\() -> view_impl this)
    jregisterMethod header_ "getTransformInfoInterface" (\() -> getTransformInfoInterface_impl this)
    pure this

initFields_ :: AddValidationStoreFrontView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO AddValidationStoreFrontView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: AddValidationStoreFrontView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        HttpContextView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).newStoreFrontInterface ((javaCast (jio (StoreFront.new_1 (javaCast (jio (PageContext.getRequest ((jio (HttpContextView.getPageContext this))))) :: HttpServletRequest.HttpServletRequest))) :: StoreFrontInterface.StoreFrontInterface))
        when ((jio (StoreFrontInterface.getName ((jget (this).newStoreFrontInterface)))) == javaNull) $ do
            Control.Monad.void (StoreFrontInterface.setName ((jget (this).newStoreFrontInterface)) (jio (WeblisketSession.getStoreName ((jio (HttpContextView.getWeblisketSession this))))))
        pure ()


isValid :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid object_ = jmethod object_ "isValid" (\() -> (isValid_impl (javaCast object_ :: AddValidationStoreFrontView))) ()

isValid_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_super object_ = (isValid_impl (javaCast object_ :: AddValidationStoreFrontView))

isValid_impl :: AddValidationStoreFrontView -> IO (Bool)
isValid_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to validate form" this (jget ((jget (this).base.commonStrings)).iS_VALID) e)
            javaReturn (False)
            ) $ do
            valid <- newIORef =<< jpure (True)
            when ((jio (StoreFrontInterface.isValid ((jget (this).newStoreFrontInterface)))) == False) $ do
                jset valid (False)
            when ((jio (StoreFrontFactory.getInstance (jio (StoreFrontInterface.getName ((jget (this).newStoreFrontInterface)))))) /= javaNull) $ do
                jset valid (False)
            when (jio (AbFile.isFile ((jio (AbFile.createAbFileFromAbPath (jio (AbPath.new_2 (jio (AddValidationStoreFrontView.getStoreViewsPath this)) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)))))))) $ do
                jset valid (False)
            javaReturn ((jget valid))


-- throws Exception
getStoreViewsPath :: (JavaObjectClass this_) => this_ -> IO (String)
getStoreViewsPath object_ = jmethod object_ "getStoreViewsPath" (\() -> (getStoreViewsPath_impl (javaCast object_ :: AddValidationStoreFrontView))) ()

getStoreViewsPath_super :: (JavaObjectClass this_) => this_ -> IO (String)
getStoreViewsPath_super object_ = (getStoreViewsPath_impl (javaCast object_ :: AddValidationStoreFrontView))

getStoreViewsPath_impl :: AddValidationStoreFrontView -> IO (String)
getStoreViewsPath_impl this = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jio (URLGLOBALS.getMainPath)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (FREEBLISKET_PATH_GLOBALS.getInstance))).xSLPATH))
        Control.Monad.void (StringMaker.append stringBuffer (jio (StoreFrontInterface.getName ((jget (this).newStoreFrontInterface)))))
        (StringMaker.toString stringBuffer)


validationInfo :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo object_ = jmethod object_ "validationInfo" (\() -> (validationInfo_impl (javaCast object_ :: AddValidationStoreFrontView))) ()

validationInfo_super :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo_super object_ = (validationInfo_impl (javaCast object_ :: AddValidationStoreFrontView))

validationInfo_impl :: AddValidationStoreFrontView -> IO (String)
validationInfo_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to generate validation error info" this "validationInfo()" e)
            javaReturn ("Error Validating Form")
            ) $ do
            stringBuffer <- (StringMaker.new_)
            when ((jio (StoreFrontInterface.isValid ((jget (this).newStoreFrontInterface)))) == False) $ do
                Control.Monad.void (StringMaker.append stringBuffer (jio (StoreFrontInterface.validationInfo ((jget (this).newStoreFrontInterface)))))
            when ((jio (StoreFrontFactory.getInstance (jio (StoreFrontInterface.getName ((jget (this).newStoreFrontInterface)))))) /= javaNull) $ do
                Control.Monad.void (StringMaker.append stringBuffer "Store name already used<br/>")
            when (jio (AbFile.isFile ((jio (AbFile.createAbFileFromAbPath (jio (AbPath.new_2 (jio (AddValidationStoreFrontView.getStoreViewsPath this)) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)))))))) $ do
                Control.Monad.void (StringMaker.append stringBuffer "Store name clashes with template name<br/>")
            javaReturn =<< (StringMaker.toString stringBuffer)


toValidationInfoDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc object_ = jmethod object_ "toValidationInfoDoc" (\() -> (toValidationInfoDoc_impl (javaCast object_ :: AddValidationStoreFrontView))) ()

toValidationInfoDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc_super object_ = (toValidationInfoDoc_impl (javaCast object_ :: AddValidationStoreFrontView))

toValidationInfoDoc_impl :: AddValidationStoreFrontView -> IO (Document.Document)
toValidationInfoDoc_impl this = do
        jpure (javaNull)


toValidationInfoNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode object_ a1 = jmethod object_ "toValidationInfoNode" (\() -> (toValidationInfoNode_impl (javaCast object_ :: AddValidationStoreFrontView))) () a1

toValidationInfoNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode_super object_ a1 = (toValidationInfoNode_impl (javaCast object_ :: AddValidationStoreFrontView)) a1

toValidationInfoNode_impl :: AddValidationStoreFrontView -> Document.Document -> IO (Node.Node)
toValidationInfoNode_impl this document = do
        jpure (javaNull)


-- throws Exception
view :: (JavaObjectClass this_) => this_ -> IO (String)
view object_ = jmethod object_ "view" (\() -> (view_impl (javaCast object_ :: AddValidationStoreFrontView))) ()

view_super :: (JavaObjectClass this_) => this_ -> IO (String)
view_super object_ = (view_impl (javaCast object_ :: AddValidationStoreFrontView))

view_impl :: AddValidationStoreFrontView -> IO (String)
view_impl this = do
        (ValidationOnlyTempUtil.view ((jio (ValidationOnlyTempUtil.getInstance))) (javaCast this))


-- throws Exception
getTransformInfoInterface :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface object_ = jmethod object_ "getTransformInfoInterface" (\() -> (getTransformInfoInterface_impl (javaCast object_ :: AddValidationStoreFrontView))) ()

getTransformInfoInterface_super :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_super object_ = (getTransformInfoInterface_impl (javaCast object_ :: AddValidationStoreFrontView))

getTransformInfoInterface_impl :: AddValidationStoreFrontView -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_impl this = do
        (HttpContextView.getTransformInfoInterface_super this.base)


