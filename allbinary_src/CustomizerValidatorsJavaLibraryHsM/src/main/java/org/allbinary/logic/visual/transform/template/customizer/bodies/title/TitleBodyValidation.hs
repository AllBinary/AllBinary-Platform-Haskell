{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 leIIgal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.bodies.title
module TitleBodyValidation (module TitleBodyValidation, module Validation) where

import Validation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getFormData, getFormData_super, getFormData_impl, isValid, isValid_super, isValid_impl, validationInfo, validationInfo_super, validationInfo_impl, toValidationInfoDoc, toValidationInfoDoc_super, toValidationInfoDoc_impl, toValidationInfoNode, toValidationInfoNode_super, toValidationInfoNode_impl, toXmlNode, toXmlNode_super, toXmlNode_impl, logUtil, body, titleValidation, new_1_overload1, init_1_overload1, new_1_overload2, init_1_overload2)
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
import qualified TitleView -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified DomData -- org.allbinary.data.tree.dom.DomData
import qualified DomNodeHelper -- org.allbinary.data.tree.dom.DomNodeHelper
import qualified DomNodeInterface -- org.allbinary.data.tree.dom.DomNodeInterface
import qualified DomSearchHelper -- org.allbinary.data.tree.dom.DomSearchHelper
import qualified ModDomHelper -- org.allbinary.data.tree.dom.ModDomHelper
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbSqlData -- org.allbinary.logic.communication.sql.AbSqlData
import qualified Validation -- org.allbinary.logic.control.validate.Validation
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringValidationUtil -- org.allbinary.logic.string.StringValidationUtil
import qualified BodyData -- org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData
import qualified TitleData -- org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
import qualified TitleNotRequiredValidation -- org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified NodeList -- org.w3c.dom.NodeList
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

-- implements DomNodeInterface
data TitleBodyValidation = TitleBodyValidation
    { header_ :: JavaHeader
    , base :: Validation.Validation
    , logUtil :: IORef (LogUtil.LogUtil)
    , body :: IORef (String)
    , titleValidation :: IORef (TitleNotRequiredValidation.TitleNotRequiredValidation)
    }

instance JavaNull TitleBodyValidation where
    javaNull = javaNullRecord "TitleBodyValidation"

instance JavaEquals TitleBodyValidation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TitleBodyValidation where
    (==) = jrecordEquals

instance JavaObjectClass TitleBodyValidation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Validation.Validation) a => JavaFieldOf.JFieldOf n TitleBodyValidation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TitleBodyValidation a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "body" TitleBodyValidation a where
    jfieldOf object = object.body

instance (a ~ (TitleNotRequiredValidation.TitleNotRequiredValidation)) => JavaFieldOf.JFieldOf "titleValidation" TitleBodyValidation a where
    jfieldOf object = object.titleValidation

newRecord_ :: IO TitleBodyValidation
newRecord_ = do
    base <- Validation.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    body <- newIORef ""
    titleValidation <- newIORef javaNull
    let this = TitleBodyValidation header_ base logUtil body titleValidation
    jregisterLevel header_ this
    DomNodeInterface.registerInterface_ header_
    jregisterMethod header_ "getFormData" (\() -> getFormData_impl this)
    jregisterMethod header_ "isValid" (\() -> isValid_impl this)
    jregisterMethod header_ "validationInfo" (\() -> validationInfo_impl this)
    jregisterMethod header_ "toValidationInfoDoc" (\() -> toValidationInfoDoc_impl this)
    jregisterMethod header_ "toValidationInfoNode" (\() -> toValidationInfoNode_impl this)
    jregisterMethod header_ "toXmlNode" (\() -> toXmlNode_impl this)
    pure this

initFields_ :: TitleBodyValidation -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO TitleBodyValidation
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TitleBodyValidation -> IO ()
init_ this = do
        Validation.init_ this.base
        initFields_ this
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        stringUtil <- (StringUtil.getInstance)
        jset (this).body ((jget (stringUtil).eMPTY_STRING))
        assignedValue <- (TitleNotRequiredValidation.new_)
        jset (this).titleValidation (assignedValue)
        pure ()

-- Java overloaded constructors with 1 parameters: call the overload for the types of the arguments
new_1 :: (JavaObjectClass o1) => o1 -> IO TitleBodyValidation
new_1 a1
    | jisInstanceOf a1 (javaNull :: Document.Document) = new_1_overload1 (javaCast a1 :: Document.Document)
    | jisInstanceOf a1 (javaNull :: HashMap.HashMap) = new_1_overload2 (javaCast a1 :: HashMap.HashMap)
    | otherwise = new_1_overload2 (javaCast a1 :: HashMap.HashMap)

init_1 :: (JavaObjectClass o1) => TitleBodyValidation -> o1 -> IO ()
init_1 this a1
    | jisInstanceOf a1 (javaNull :: Document.Document) = init_1_overload1 this (javaCast a1 :: Document.Document)
    | jisInstanceOf a1 (javaNull :: HashMap.HashMap) = init_1_overload2 this (javaCast a1 :: HashMap.HashMap)
    | otherwise = init_1_overload2 this (javaCast a1 :: HashMap.HashMap)


new_1_overload1 :: Document.Document -> IO TitleBodyValidation
new_1_overload1 document = do
    this <- newRecord_
    init_1_overload1 this document
    pure this

init_1_overload1 :: TitleBodyValidation -> Document.Document -> IO ()
init_1_overload1 this document = do
        Validation.init_ this.base
        initFields_ this
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) this "Constructor(document)")
        nodeList <- (Document.getElementsByTagName document (jget ((jio (BodyData.getInstance))).nAME))
        forM_ [0 .. (jio (NodeList.getLength nodeList)) - 1] $ \index -> javaIteration (pure ()) $ do
            aBodyNode <- (NodeList.item nodeList index)
            aBodyValueNode <- (DomSearchHelper.getNode (DomData.vALUE) (jio (Node.getChildNodes aBodyNode)))
            assignedValue <- (DomNodeHelper.getTextNodeValue_j1 aBodyValueNode)
            jset (this).body (assignedValue)
            titleNode <- (DomSearchHelper.getNode (jget ((jio (TitleData.getInstance))).nAME) (jio (Node.getChildNodes aBodyNode)))
            assignedValue <- (TitleNotRequiredValidation.new_1 titleNode)
            jset (this).titleValidation (assignedValue)
            when (index > 1) $ do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "To Many Body Nodes" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()

new_1_overload2 :: HashMap.HashMap -> IO TitleBodyValidation
new_1_overload2 hashMap = do
    this <- newRecord_
    init_1_overload2 this hashMap
    pure this

init_1_overload2 :: TitleBodyValidation -> HashMap.HashMap -> IO ()
init_1_overload2 this hashMap = do
        Validation.init_ this.base
        initFields_ this
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this "Constructor(hashmap)")
        Control.Monad.void (TitleBodyValidation.getFormData this hashMap)
        pure ()


-- throws Exception
getFormData :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
getFormData object_ a1 = jmethod object_ "getFormData" (\() -> (getFormData_impl (javaCast object_ :: TitleBodyValidation))) () a1

getFormData_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
getFormData_super object_ a1 = (getFormData_impl (javaCast object_ :: TitleBodyValidation)) a1

getFormData_impl :: TitleBodyValidation -> HashMap.HashMap -> IO (())
getFormData_impl this hashMap = do
        jset (this).body ((javaCast (jio (HashMap.get hashMap (jget ((jio (BodyData.getInstance))).nAME))) :: String))
        assignedValue <- (TitleNotRequiredValidation.new_1 hashMap)
        jset (this).titleValidation (assignedValue)
        pure ()


isValid :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid object_ = jmethod object_ "isValid" (\() -> (isValid_impl (javaCast object_ :: TitleBodyValidation))) ()

isValid_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_super object_ = (isValid_impl (javaCast object_ :: TitleBodyValidation))

isValid_impl :: TitleBodyValidation -> IO (Bool)
isValid_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to validate form" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iS_VALID) e)
            javaReturn (False)
            ) $ do
            isValid <- newIORef =<< jpure (True)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "TitleBodyValidation" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iS_VALID))
            when (Prelude.not (jio (StringValidationUtil.isValidNotRequired ((jio (StringValidationUtil.getInstance))) (jget (this).body) (jget ((jio (BodyData.getInstance))).mIN) (AbSqlData.mAXBLOB)))) $ do
                jset isValid (False)
            when (Prelude.not (jio (TitleNotRequiredValidation.isValid ((jget (this).titleValidation))))) $ do
                jset isValid (False)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("TitleBodyValidation: " ++ javaToString (jget isValid)) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iS_VALID))
            javaReturn ((jget isValid))


validationInfo :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo object_ = jmethod object_ "validationInfo" (\() -> (validationInfo_impl (javaCast object_ :: TitleBodyValidation))) ()

validationInfo_super :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo_super object_ = (validationInfo_impl (javaCast object_ :: TitleBodyValidation))

validationInfo_impl :: TitleBodyValidation -> IO (String)
validationInfo_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to generate validation error info" this "validationInfo()" e)
            javaReturn ("Error Validating Form")
            ) $ do
            stringBuffer <- (StringMaker.new_)
            do
                Control.Monad.void (StringMaker.append stringBuffer "Error: Data submitted is < ")
                Control.Monad.void (StringMaker.appendint stringBuffer (jget ((jio (BodyData.getInstance))).mIN))
                Control.Monad.void (StringMaker.append stringBuffer " or > ")
                Control.Monad.void (StringMaker.appendint stringBuffer (AbSqlData.mAXBLOB))
            javaReturn =<< (StringMaker.toString stringBuffer)


toValidationInfoDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc object_ = jmethod object_ "toValidationInfoDoc" (\() -> (toValidationInfoDoc_impl (javaCast object_ :: TitleBodyValidation))) ()

toValidationInfoDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc_super object_ = (toValidationInfoDoc_impl (javaCast object_ :: TitleBodyValidation))

toValidationInfoDoc_impl :: TitleBodyValidation -> IO (Document.Document)
toValidationInfoDoc_impl this = do
        jpure (javaNull)


toValidationInfoNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode object_ a1 = jmethod object_ "toValidationInfoNode" (\() -> (toValidationInfoNode_impl (javaCast object_ :: TitleBodyValidation))) () a1

toValidationInfoNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode_super object_ a1 = (toValidationInfoNode_impl (javaCast object_ :: TitleBodyValidation)) a1

toValidationInfoNode_impl :: TitleBodyValidation -> Document.Document -> IO (Node.Node)
toValidationInfoNode_impl this document = do
        jpure (javaNull)


-- throws Exception
toXmlNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode object_ a1 = jmethod object_ "toXmlNode" (\() -> (toXmlNode_impl (javaCast object_ :: TitleBodyValidation))) () a1

toXmlNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode_super object_ a1 = (toXmlNode_impl (javaCast object_ :: TitleBodyValidation)) a1

toXmlNode_impl :: TitleBodyValidation -> Document.Document -> IO (Node.Node)
toXmlNode_impl this document = do
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Title Body: " ++ (jget (this).body)) this "toXmlNode(document)")
        node <- (fmap (\value_ -> javaCast value_ :: Node.Node) (ModDomHelper.createNameValueNodes_j3 document (jget ((jio (BodyData.getInstance))).nAME) (jget (this).body)))
        Control.Monad.void (Node.appendChild node (jio (TitleNotRequiredValidation.toXmlNode ((jget (this).titleValidation)) document)))
        jpure (node)


