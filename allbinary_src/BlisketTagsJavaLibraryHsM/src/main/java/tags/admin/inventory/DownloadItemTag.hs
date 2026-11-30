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
-- package tags.admin.inventory
module DownloadItemTag (module DownloadItemTag, module StoreValidationTransformTag) where

import StoreValidationTransformTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, doStartTag, doStartTag_super, doStartTag_impl)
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
import qualified ValidationTransformTag -- same package or java.lang
import qualified TransformTag -- same package or java.lang
import qualified TransformInfoTag -- same package or java.lang
import qualified ModifyTag -- same package or java.lang
import qualified HelperTag -- same package or java.lang
import qualified PropertiesTag -- same package or java.lang
import qualified CommandTag -- same package or java.lang
import qualified CustomTagSupport -- same package or java.lang
import qualified JspTagException -- javax.servlet.jsp.JspTagException
import qualified AbResponseHandler -- org.allbinary.logic.communication.http.request.AbResponseHandler
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified StoreValidationTransformTag -- tags.StoreValidationTransformTag
import qualified GLOBALS2 -- org.allbinary.globals.GLOBALS2

default (Int, Int64, Double)

data DownloadItemTag = DownloadItemTag
    { header_ :: JavaHeader
    , base :: StoreValidationTransformTag.StoreValidationTransformTag
    }

instance JavaNull DownloadItemTag where
    javaNull = javaNullRecord "DownloadItemTag"

instance JavaEquals DownloadItemTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DownloadItemTag where
    (==) = jrecordEquals

instance JavaObjectClass DownloadItemTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "tags.admin.inventory.DownloadItemTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (StoreValidationTransformTag.StoreValidationTransformTag) a => JavaFieldOf.JFieldOf n DownloadItemTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO DownloadItemTag
newRecord_ = do
    base <- StoreValidationTransformTag.newRecord_
    let header_ = base.header_
    let this = DownloadItemTag header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "doStartTag" (\() -> doStartTag_impl this)
    pure this

initFields_ :: DownloadItemTag -> IO ()
initFields_ this = do
    pure ()

new_ :: IO DownloadItemTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DownloadItemTag -> IO ()
init_ this = do
        StoreValidationTransformTag.init_ this.base
        initFields_ this
        pure ()
        pure ()


-- throws JspTagException
doStartTag :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag object_ = jmethod object_ "doStartTag" (\() -> (doStartTag_impl (javaCast object_ :: DownloadItemTag))) ()

doStartTag_super :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag_super object_ = (doStartTag_impl (javaCast object_ :: DownloadItemTag))

doStartTag_impl :: DownloadItemTag -> IO (Int)
doStartTag_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (AbResponseHandler.sendJspTagLicensingRedirect (jget (this).base.pageContext) (javaCast e))
            javaReturn (sKIP_BODY :: Int)
            ) $ do
            when ((jio (StoreValidationTransformTag.getCommand this)) /= javaNull) $ do
                if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.vIEW)) - 1) == 0) then do
                    javaThrow ((JavaException "Exception" ("No Such View Command: " ++ (jio (StoreValidationTransformTag.getCommand this)))))
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNSERT)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Add Inventory Item Validation View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.admin.inventory.download.AddFileValidationView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).dELETE)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Delete Inventory Item Validation View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.admin.inventory.download.DeleteFileValidationView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.eDIT)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Edit Inventory Item Validation View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.admin.inventory.download.EditValidationView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.nEW)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "New Inventory Item Validation View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.admin.inventory.download.NewValidationView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).uPDATE)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Update Inventory Item Validation View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.admin.inventory.download.UpdateFileValidationView")
                else do
                    javaThrow ((JavaException "Exception" ("No Such View Command: " ++ (jio (StoreValidationTransformTag.getCommand this)))))
                javaReturn =<< (StoreValidationTransformTag.doStartTag_super this.base)
            javaThrow ((JavaException "Exception" "Command Null"))


