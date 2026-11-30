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
-- package views.admin.inventory.download
module AddFileValidationView (module AddFileValidationView, module DownloadableInventoryItemView) where

import DownloadableInventoryItemView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, isValid_j0, isValid_j0_super, isValid_j0_impl, isValid, toValidationInfoDoc, toValidationInfoDoc_super, toValidationInfoDoc_impl, toValidationInfoNode, toValidationInfoNode_super, toValidationInfoNode_impl, validationInfo_j0, validationInfo_j0_super, validationInfo_j0_impl, validationInfo, isValid_j2, isValid_j2_super, isValid_j2_impl, isValid, validationInfo_j3, validationInfo_j3_super, validationInfo_j3_impl, validationInfo, getTransformInfoInterface, getTransformInfoInterface_super, getTransformInfoInterface_impl, logUtil, basicItemData, aDDPRODUCT, aDDANOTHERDOWNLOADABLE)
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
import qualified Any -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified ItemInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified WeblisketSession -- same package or java.lang
import qualified HttpStoreComponentView -- same package or java.lang
import qualified Validation -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified StoreFrontFactory -- org.allbinary.business.context.modules.storefront.StoreFrontFactory
import qualified StoreFrontInterface -- org.allbinary.business.context.modules.storefront.StoreFrontInterface
import qualified BasicItemData -- org.allbinary.business.user.commerce.inventory.item.BasicItemData
import qualified BasicItemValidation -- org.allbinary.business.user.commerce.inventory.item.BasicItemValidation
import qualified DownloadItemData -- org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData
import qualified DownloadableItem -- org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
import qualified DownloadableItemValidation -- org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation
import qualified MoneyException -- org.allbinary.business.user.commerce.money.MoneyException
import qualified InventoryEntity -- org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
import qualified InventoryEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
import qualified GLOBALS2 -- org.allbinary.globals.GLOBALS2
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified HttpFileUploadUtil -- org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ValidationComponentInterface -- org.allbinary.logic.control.validate.ValidationComponentInterface
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified FileData -- org.allbinary.logic.io.file.FileData
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringValidationUtil -- org.allbinary.logic.string.StringValidationUtil
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified FileItem -- org.apache.commons.fileupload.FileItem
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified DownloadableInventoryItemView

default (Int, Int64, Double)

-- implements ValidationComponentInterface
data AddFileValidationView = AddFileValidationView
    { header_ :: JavaHeader
    , base :: DownloadableInventoryItemView.DownloadableInventoryItemView
    , logUtil :: IORef (LogUtil.LogUtil)
    , basicItemData :: IORef (BasicItemData.BasicItemData)
    }

instance JavaNull AddFileValidationView where
    javaNull = javaNullRecord "AddFileValidationView"

instance JavaEquals AddFileValidationView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AddFileValidationView where
    (==) = jrecordEquals

instance JavaObjectClass AddFileValidationView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.admin.inventory.download.AddFileValidationView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (DownloadableInventoryItemView.DownloadableInventoryItemView) a => JavaFieldOf.JFieldOf n AddFileValidationView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AddFileValidationView a where
    jfieldOf object = object.logUtil

instance (a ~ (BasicItemData.BasicItemData)) => JavaFieldOf.JFieldOf "basicItemData" AddFileValidationView a where
    jfieldOf object = object.basicItemData

aDDPRODUCT :: String
aDDPRODUCT = "Finish"

aDDANOTHERDOWNLOADABLE :: String
aDDANOTHERDOWNLOADABLE = "Add Another"

newRecord_ :: IO AddFileValidationView
newRecord_ = do
    base <- DownloadableInventoryItemView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    basicItemData <- newIORef javaNull
    let this = AddFileValidationView header_ base logUtil basicItemData
    jregisterLevel header_ this
    ValidationComponentInterface.registerInterface_ header_
    jregisterMethod header_ "isValid" (\() -> isValid_j0_impl this)
    jregisterMethod header_ "toValidationInfoDoc" (\() -> toValidationInfoDoc_impl this)
    jregisterMethod header_ "toValidationInfoNode" (\() -> toValidationInfoNode_impl this)
    jregisterMethod header_ "validationInfo" (\() -> validationInfo_j0_impl this)
    jregisterMethod header_ "isValid_2" (\() -> isValid_j2_impl this)
    jregisterMethod header_ "validationInfo_3" (\() -> validationInfo_j3_impl this)
    jregisterMethod header_ "getTransformInfoInterface" (\() -> getTransformInfoInterface_impl this)
    pure this

initFields_ :: AddFileValidationView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.basicItemData =<< (BasicItemData.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO AddFileValidationView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: AddFileValidationView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        DownloadableInventoryItemView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


isValid_j0 :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_j0 object_ = jmethod object_ "isValid" (\() -> (isValid_j0_impl (javaCast object_ :: AddFileValidationView))) ()

isValid_j0_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_j0_super object_ = (isValid_j0_impl (javaCast object_ :: AddFileValidationView))

isValid_j0_impl :: AddFileValidationView -> IO (Bool)
isValid_j0_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Exception in validation" this (jget ((jget (this).base.base.commonStrings)).iS_VALID) e)
            javaReturn (False)
            ) $ do
            command <- jpure ((javaCast (jio (HashMap.get ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (GLOBALS2.aDMINCOMMAND))) :: String))
            when ((jio (StringValidationUtil.isEmpty ((jio (StringValidationUtil.getInstance))) command)) || ((((Prelude.fromEnum (Prelude.compare command (AddFileValidationView.aDDPRODUCT)) - 1) /= 0) && ((Prelude.fromEnum (Prelude.compare command aDDANOTHERDOWNLOADABLE) - 1) /= 0)))) $ do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Invalid AdminCommand=" ++ command) this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
                javaReturn (False)
            Control.Exception.handle (\(e :: JavaException) -> do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Existing Item With MoneyException" this (jget ((jget (this).base.base.commonStrings)).iS_VALID) e)
                ) $ do
                inventoryEntity <- (InventoryEntityFactory.getInventoryEntityInstance ((jio (InventoryEntityFactory.getInstance))))
                assignedValue <- (InventoryEntity.getItem inventoryEntity (jget (this).base.id))
                jset (this).base.itemInterface (assignedValue)
            when ((jget (this).base.itemInterface) == javaNull) $ do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Item Does Not Exist" this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
                javaReturn (False)
            when ((jio (BasicItemValidation.isValid ((jio (BasicItemValidation.new_1 (jget (this).base.itemInterface)))))) == False) $ do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "BasicItem is not valid" this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
                javaReturn (False)
            storeFrontInterface <- (fmap (\value_ -> javaCast value_ :: StoreFrontInterface.StoreFrontInterface) (StoreFrontFactory.getInstance (jio (WeblisketSession.getStoreName ((jio (DownloadableInventoryItemView.getWeblisketSession this)))))))
            fullCategory <- (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jio (URLGLOBALS.getWebappPath))))) (jio (StoreFrontInterface.getCurrentHostNamePath storeFrontInterface))))) (jio (ItemInterface.getCategory ((jget (this).base.itemInterface))))))))
            categoryFile <- (AbFile.createAbFile fullCategory)
            when (Prelude.not (jio (AbFile.isDirectory categoryFile))) $ do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Category Does Not Exist: " ++ fullCategory) this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
                javaReturn (False)
            downloadableFileObject <- (HashMap.get ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.fILE))
            if (jio (HttpFileUploadUtil.isValid ((jio (HttpFileUploadUtil.getInstance))) downloadableFileObject)) then do
                fileItem <- jpure ((javaCast downloadableFileObject :: FileItem.FileItem))
                fileName <- (FileItem.getName fileItem)
                size <- (FileItem.getSize fileItem)
                Control.Monad.void (HttpFileUploadUtil.log fileItem)
                if ((jio (AddFileValidationView.isValid_j2 this fileName (size))) == False) then do
                    javaReturn (False)
                else do
                    Control.Monad.void (DownloadableInventoryItemView.processFile this fileItem)
                    Control.Monad.void (HashMap.put ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.sIZE) (javaToString size))
            else do
                Control.Monad.void (HashMap.remove ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.fILE))
            licenseFileObject <- (HashMap.get ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.lICENSE_FILE))
            if (jio (HttpFileUploadUtil.isValid ((jio (HttpFileUploadUtil.getInstance))) licenseFileObject)) then do
                fileItem <- jpure ((javaCast licenseFileObject :: FileItem.FileItem))
                fileName <- (FileItem.getName fileItem)
                size <- (FileItem.getSize fileItem)
                Control.Monad.void (HttpFileUploadUtil.log fileItem)
                if ((jio (AddFileValidationView.isValid_j2 this fileName (size))) == False) then do
                    pure ()
                else do
                    Control.Monad.void (DownloadableInventoryItemView.processFile this fileItem)
            else do
                Control.Monad.void (HashMap.remove ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.lICENSE_FILE))
            extraFilesObject <- (HashMap.get ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.eXTRA_FILES))
            if (jio (HttpFileUploadUtil.isValid ((jio (HttpFileUploadUtil.getInstance))) extraFilesObject)) then do
                fileItem <- jpure ((javaCast extraFilesObject :: FileItem.FileItem))
                fileName <- (FileItem.getName fileItem)
                size <- (FileItem.getSize fileItem)
                Control.Monad.void (HttpFileUploadUtil.log fileItem)
                if ((jio (AddFileValidationView.isValid_j2 this fileName (size))) == False) then do
                    pure ()
                else do
                    Control.Monad.void (DownloadableInventoryItemView.processFile this fileItem)
                    Control.Monad.void (DownloadableInventoryItemView.unzip this fileItem)
            else do
                Control.Monad.void (HashMap.remove ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.eXTRA_FILES))
            hashMap <- (DownloadableInventoryItemView.getRequestHashMap this)
            Control.Monad.void (HashMap.put hashMap (jget ((jget this.basicItemData)).iD) (jio (ItemInterface.getId ((jget (this).base.itemInterface)))))
            licenseObject <- (HashMap.get hashMap (DownloadItemData.lICENSE_FILE))
            if (licenseObject /= javaNull) then do
                Control.Monad.void (HashMap.put hashMap (DownloadItemData.lICENSE_FILE) (jio (FileItem.getName (((javaCast licenseObject :: FileItem.FileItem))))))
            else do
                Control.Monad.void (HashMap.put hashMap (DownloadItemData.lICENSE_FILE) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            fileObject <- (HashMap.get hashMap (DownloadItemData.fILE))
            if (fileObject /= javaNull) then do
                Control.Monad.void (HashMap.put hashMap (DownloadItemData.fILE) (jio (FileItem.getName (((javaCast fileObject :: FileItem.FileItem))))))
            else do
                Control.Monad.void (HashMap.put hashMap (DownloadItemData.fILE) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            assignedValue <- (DownloadableItem.new_1 hashMap)
            jset (this).base.downloadableItem (assignedValue)
            downloadableItemValidation <- (DownloadableItemValidation.new_1 (jget (this).base.downloadableItem))
            when ((jio (DownloadableItemValidation.isValid downloadableItemValidation)) == False) $ do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "DownloadableItem is not valid" this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
                javaReturn (False)
            javaReturn (True)


toValidationInfoDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc object_ = jmethod object_ "toValidationInfoDoc" (\() -> (toValidationInfoDoc_impl (javaCast object_ :: AddFileValidationView))) ()

toValidationInfoDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc_super object_ = (toValidationInfoDoc_impl (javaCast object_ :: AddFileValidationView))

toValidationInfoDoc_impl :: AddFileValidationView -> IO (Document.Document)
toValidationInfoDoc_impl this = do
        jpure (javaNull)


toValidationInfoNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode object_ a1 = jmethod object_ "toValidationInfoNode" (\() -> (toValidationInfoNode_impl (javaCast object_ :: AddFileValidationView))) () a1

toValidationInfoNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode_super object_ a1 = (toValidationInfoNode_impl (javaCast object_ :: AddFileValidationView)) a1

toValidationInfoNode_impl :: AddFileValidationView -> Document.Document -> IO (Node.Node)
toValidationInfoNode_impl this document = do
        jpure (javaNull)


validationInfo_j0 :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo_j0 object_ = jmethod object_ "validationInfo" (\() -> (validationInfo_j0_impl (javaCast object_ :: AddFileValidationView))) ()

validationInfo_j0_super :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo_j0_super object_ = (validationInfo_j0_impl (javaCast object_ :: AddFileValidationView))

validationInfo_j0_impl :: AddFileValidationView -> IO (String)
validationInfo_j0_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to generate validation error info" this "validationInfo()" e)
            javaReturn ("Error Getting Validation Info")
            ) $ do
            stringBuffer <- (StringMaker.new_)
            command <- jpure ((javaCast (jio (HashMap.get ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (GLOBALS2.aDMINCOMMAND))) :: String))
            when ((jio (StringValidationUtil.isEmpty ((jio (StringValidationUtil.getInstance))) command)) || ((((Prelude.fromEnum (Prelude.compare command (AddFileValidationView.aDDPRODUCT)) - 1) /= 0) && ((Prelude.fromEnum (Prelude.compare command aDDANOTHERDOWNLOADABLE) - 1) /= 0)))) $ do
                javaReturn ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            when ((jget (this).base.itemInterface) == javaNull) $ do
                iTEM_NOT_FOUND <- jpure ("Item Does Not Exist")
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) iTEM_NOT_FOUND this "validationInfo()")
                javaReturn (iTEM_NOT_FOUND)
            basicItemValidation <- (BasicItemValidation.new_1 (jget (this).base.itemInterface))
            when ((jio (BasicItemValidation.isValid basicItemValidation)) == False) $ do
                Control.Monad.void (StringMaker.append stringBuffer (jio (BasicItemValidation.validationInfo basicItemValidation)))
                Control.Monad.void (StringMaker.append stringBuffer "<br/>")
            storeFrontInterface <- (fmap (\value_ -> javaCast value_ :: StoreFrontInterface.StoreFrontInterface) (StoreFrontFactory.getInstance (jio (WeblisketSession.getStoreName ((jio (DownloadableInventoryItemView.getWeblisketSession this)))))))
            fullCategory <- (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jio (URLGLOBALS.getWebappPath))))) (jio (StoreFrontInterface.getCurrentHostNamePath storeFrontInterface))))) (jio (ItemInterface.getCategory ((jget (this).base.itemInterface))))))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Category: " ++ fullCategory) this "validationInfo()")
            categoryFile <- (AbFile.createAbFile fullCategory)
            when (Prelude.not (jio (AbFile.isDirectory categoryFile))) $ do
                Control.Monad.void (StringMaker.append stringBuffer "Category ")
                Control.Monad.void (StringMaker.append stringBuffer (jio (ItemInterface.getCategory ((jget (this).base.itemInterface)))))
                Control.Monad.void (StringMaker.append stringBuffer " does not exist.")
                Control.Monad.void (StringMaker.append stringBuffer "<br />")
            downloadableFileObject <- (HashMap.get ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.fILE))
            if (jio (HttpFileUploadUtil.isValid ((jio (HttpFileUploadUtil.getInstance))) downloadableFileObject)) then do
                fileItem <- jpure ((javaCast downloadableFileObject :: FileItem.FileItem))
                fileName <- (FileItem.getName fileItem)
                size <- (FileItem.getSize fileItem)
                Control.Monad.void (AddFileValidationView.validationInfo_j3 this stringBuffer fileName (size))
            else do
                Control.Monad.void (StringMaker.append stringBuffer "Download File Missing")
                Control.Monad.void (StringMaker.append stringBuffer "<br/>")
            licenseFileObject <- (HashMap.get ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.lICENSE_FILE))
            if (jio (HttpFileUploadUtil.isValid ((jio (HttpFileUploadUtil.getInstance))) licenseFileObject)) then do
                fileItem <- jpure ((javaCast licenseFileObject :: FileItem.FileItem))
                fileName <- (FileItem.getName fileItem)
                size <- (FileItem.getSize fileItem)
                Control.Monad.void (AddFileValidationView.validationInfo_j3 this stringBuffer fileName (size))
            else do
                pure ()
            extraFilesObject <- (HashMap.get ((jio (DownloadableInventoryItemView.getRequestHashMap this))) (DownloadItemData.eXTRA_FILES))
            if (jio (HttpFileUploadUtil.isValid ((jio (HttpFileUploadUtil.getInstance))) extraFilesObject)) then do
                fileItem <- jpure ((javaCast extraFilesObject :: FileItem.FileItem))
                fileName <- (FileItem.getName fileItem)
                size <- (FileItem.getSize fileItem)
                Control.Monad.void (AddFileValidationView.validationInfo_j3 this stringBuffer fileName (size))
            else do
                pure ()
            when ((jget (this).base.downloadableItem) /= javaNull) $ do
                downloadableItemValidation <- (DownloadableItemValidation.new_1 (jget (this).base.downloadableItem))
                when ((jio (DownloadableItemValidation.isValid downloadableItemValidation)) == False) $ do
                    log <- (DownloadableItemValidation.validationInfo downloadableItemValidation)
                    when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) log this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
                    Control.Monad.void (StringMaker.append stringBuffer log)
                    Control.Monad.void (StringMaker.append stringBuffer "<br/>")
            javaReturn =<< (StringMaker.toString stringBuffer)


-- throws Exception
isValid_j2 :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (Bool)
isValid_j2 object_ a1 a2 = jmethod object_ "isValid_2" (\() -> (isValid_j2_impl (javaCast object_ :: AddFileValidationView))) () a1 a2

isValid_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (Bool)
isValid_j2_super object_ a1 a2 = (isValid_j2_impl (javaCast object_ :: AddFileValidationView)) a1 a2

isValid_j2_impl :: AddFileValidationView -> String -> Int64 -> IO (Bool)
isValid_j2_impl this fileName size = do
    javaCatchReturn $ do
        fileData <- (FileData.getInstance)
        if (size > (Prelude.fromIntegral (jget (fileData).mINDOWNLOADABLEFILESIZE))) then do
            if (size < (Prelude.fromIntegral (jget (fileData).mAXDOWNLOADABLEFILESIZE))) then do
                if (Prelude.not (jio (StringValidationUtil.isValidRequired ((jio (StringValidationUtil.getInstance))) fileName (jget (fileData).mINLEN) (jget (fileData).mAXLEN)))) then do
                    when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                        stringBuffer <- (StringMaker.new_)
                        Control.Monad.void (StringMaker.append stringBuffer "File name is not valid: ")
                        Control.Monad.void (StringMaker.append stringBuffer fileName)
                        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
                    javaReturn (False)
                else do
                    pure ()
            else do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                    stringBuffer <- (StringMaker.new_)
                    Control.Monad.void (StringMaker.append stringBuffer "File Size To Large: ")
                    Control.Monad.void (StringMaker.appendlong stringBuffer (size))
                    Control.Monad.void (StringMaker.append stringBuffer ">")
                    Control.Monad.void (StringMaker.appendint stringBuffer (jget (fileData).mAXDOWNLOADABLEFILESIZE))
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
                javaReturn (False)
        else do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                stringBuffer <- (StringMaker.new_)
                Control.Monad.void (StringMaker.append stringBuffer "File Size To Small: ")
                Control.Monad.void (StringMaker.appendlong stringBuffer (size))
                Control.Monad.void (StringMaker.append stringBuffer ">")
                Control.Monad.void (StringMaker.appendint stringBuffer (jget (fileData).mINDOWNLOADABLEFILESIZE))
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this (jget ((jget (this).base.base.commonStrings)).iS_VALID))
            javaReturn (False)
        jpure (True)

-- The Java overloads of isValid by their parameter count
class JArity_AddFileValidationView_isValid f_ where
    isValid :: f_
instance (JavaObjectClass this_, r_ ~ (Bool)) => JArity_AddFileValidationView_isValid (this_ -> IO r_) where
    isValid = isValid_j0
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int64), r_ ~ (Bool)) => JArity_AddFileValidationView_isValid (this_ -> a1 -> a2 -> IO r_) where
    isValid = isValid_j2


validationInfo_j3 :: (JavaObjectClass this_) => this_ -> StringMaker.StringMaker -> String -> Int64 -> IO (())
validationInfo_j3 object_ a1 a2 a3 = jmethod object_ "validationInfo_3" (\() -> (validationInfo_j3_impl (javaCast object_ :: AddFileValidationView))) () a1 a2 a3

validationInfo_j3_super :: (JavaObjectClass this_) => this_ -> StringMaker.StringMaker -> String -> Int64 -> IO (())
validationInfo_j3_super object_ a1 a2 a3 = (validationInfo_j3_impl (javaCast object_ :: AddFileValidationView)) a1 a2 a3

validationInfo_j3_impl :: AddFileValidationView -> StringMaker.StringMaker -> String -> Int64 -> IO (())
validationInfo_j3_impl this stringBuffer fileName size = do
        fileData <- (FileData.getInstance)
        when (size > (Prelude.fromIntegral (jget (fileData).mINDOWNLOADABLEFILESIZE))) $ do
            if (size < (Prelude.fromIntegral (jget (fileData).mAXDOWNLOADABLEFILESIZE))) then do
                if (Prelude.not (jio (StringValidationUtil.isValidRequired ((jio (StringValidationUtil.getInstance))) fileName (jget (fileData).mINLEN) (jget (fileData).mAXLEN)))) then do
                    Control.Monad.void (StringMaker.append stringBuffer "File Name must be more than ")
                    Control.Monad.void (StringMaker.appendint stringBuffer (jget (fileData).mINLEN))
                    Control.Monad.void (StringMaker.append stringBuffer " and less than ")
                    Control.Monad.void (StringMaker.appendint stringBuffer (jget (fileData).mAXLEN))
                    Control.Monad.void (StringMaker.append stringBuffer " characters in length: ")
                    Control.Monad.void (StringMaker.append stringBuffer fileName)
                    Control.Monad.void (StringMaker.append stringBuffer "<br/>")
                else do
                    pure ()
            else do
                Control.Monad.void (StringMaker.append stringBuffer "File Is Not The Right Size. ")
                Control.Monad.void (StringMaker.appendint stringBuffer (jget (fileData).mINDOWNLOADABLEFILESIZE))
                Control.Monad.void (StringMaker.append stringBuffer "< >")
                Control.Monad.void (StringMaker.appendint stringBuffer (jget (fileData).mAXDOWNLOADABLEFILESIZE))
                Control.Monad.void (StringMaker.append stringBuffer "<br/>")
        pure ()

-- The Java overloads of validationInfo by their parameter count
class JArity_AddFileValidationView_validationInfo f_ where
    validationInfo :: f_
instance (JavaObjectClass this_, r_ ~ (String)) => JArity_AddFileValidationView_validationInfo (this_ -> IO r_) where
    validationInfo = validationInfo_j0
instance (JavaObjectClass this_, a1 ~ (StringMaker.StringMaker), a2 ~ (String), a3 ~ (Int64), r_ ~ (())) => JArity_AddFileValidationView_validationInfo (this_ -> a1 -> a2 -> a3 -> IO r_) where
    validationInfo = validationInfo_j3


-- throws Exception
getTransformInfoInterface :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface object_ = jmethod object_ "getTransformInfoInterface" (\() -> (getTransformInfoInterface_impl (javaCast object_ :: AddFileValidationView))) ()

getTransformInfoInterface_super :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_super object_ = (getTransformInfoInterface_impl (javaCast object_ :: AddFileValidationView))

getTransformInfoInterface_impl :: AddFileValidationView -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_impl this = do
        (DownloadableInventoryItemView.getTransformInfoInterface_super this.base)


