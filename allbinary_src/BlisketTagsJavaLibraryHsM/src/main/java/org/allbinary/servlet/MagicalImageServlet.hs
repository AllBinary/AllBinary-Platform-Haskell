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
-- package org.allbinary.servlet
module MagicalImageServlet (module MagicalImageServlet, module HttpServlet) where

import HttpServlet hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, processRequest, processRequest_super, processRequest_impl, doGet, doGet_super, doGet_impl, doPost, doPost_super, doPost_impl, getServletInfo, getServletInfo_super, getServletInfo_impl, logUtil, commonStrings)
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
import qualified BlisketServletUtil -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified ByteArrayOutputStream -- java.io.ByteArrayOutputStream
import qualified IOException -- java.io.IOException
import qualified InputStream -- java.io.InputStream
import qualified ServletException -- javax.servlet.ServletException
import qualified HttpServlet -- javax.servlet.http.HttpServlet
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified HttpServletResponse -- javax.servlet.http.HttpServletResponse
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CloudStreamUtil -- org.allbinary.logic.io.CloudStreamUtil
import qualified StreamUtil -- org.allbinary.logic.io.StreamUtil
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data MagicalImageServlet = MagicalImageServlet
    { header_ :: JavaHeader
    , base :: HttpServlet.HttpServlet
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    }

instance JavaNull MagicalImageServlet where
    javaNull = javaNullRecord "MagicalImageServlet"

instance JavaEquals MagicalImageServlet where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MagicalImageServlet where
    (==) = jrecordEquals

instance JavaObjectClass MagicalImageServlet where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.servlet.MagicalImageServlet"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HttpServlet.HttpServlet) a => JavaFieldOf.JFieldOf n MagicalImageServlet a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" MagicalImageServlet a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" MagicalImageServlet a where
    jfieldOf object = object.commonStrings

newRecord_ :: IO MagicalImageServlet
newRecord_ = do
    base <- HttpServlet.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    let this = MagicalImageServlet header_ base logUtil commonStrings
    jregisterLevel header_ this
    jregisterMethod header_ "processRequest" (\() -> processRequest_impl this)
    jregisterMethod header_ "doGet" (\() -> doGet_impl this)
    jregisterMethod header_ "doPost" (\() -> doPost_impl this)
    jregisterMethod header_ "getServletInfo" (\() -> getServletInfo_impl this)
    pure this

initFields_ :: MagicalImageServlet -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO MagicalImageServlet
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: MagicalImageServlet -> IO ()
init_ this = do
    HttpServlet.init_ this.base
    initFields_ this


-- throws ServletException, IOException
processRequest :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
processRequest object_ a1 a2 = jmethod object_ "processRequest" (\() -> (processRequest_impl (javaCast object_ :: MagicalImageServlet))) () a1 a2

processRequest_super :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
processRequest_super object_ a1 a2 = (processRequest_impl (javaCast object_ :: MagicalImageServlet)) a1 a2

processRequest_impl :: MagicalImageServlet -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
processRequest_impl this request response = do
        inputStream <- newIORef =<< jpure (javaNull)
        flip Control.Exception.finally (do
            Control.Monad.void (StreamUtil.close ((jio (StreamUtil.getInstance))) (jio (HttpServletResponse.getOutputStream response)))
            when (Prelude.not (jio (StreamUtil.close ((jio (StreamUtil.getInstance))) (javaCast (jget inputStream))))) $ do
                Control.Monad.void (HttpServletResponse.sendError response (HttpServletResponse.sC_NOT_FOUND))
            ) $ Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "processRequest()" e)
            ) $ do
            Control.Monad.void (BlisketServletUtil.init ((jio (BlisketServletUtil.getInstance))) request)
            requestURI <- (HttpServletRequest.getRequestURI request)
            file <- (AbFile.createAbFile ((jio (URLGLOBALS.getWebappPath)) ++ requestURI))
            assignedValue <- (CloudStreamUtil.getFileAnyWhere ((jio (CloudStreamUtil.getInstance))) file)
            jset inputStream (assignedValue)
            outputStream <- (ByteArrayOutputStream.new_1 8000)
            byteArray <- (StreamUtil.getByteArray ((jio (StreamUtil.getInstance))) (jget inputStream) outputStream (jnewArray (16384) 0 :: JavaArray (Int8)))
            Control.Monad.void (HttpServletResponse.setContentType response "image/jpeg;charset=utf-8")
            Control.Monad.void (HttpServletResponse.write ((jio (HttpServletResponse.getOutputStream response))) byteArray)
        pure ()


-- throws ServletException, IOException
doGet :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
doGet object_ a1 a2 = jmethod object_ "doGet" (\() -> (doGet_impl (javaCast object_ :: MagicalImageServlet))) () a1 a2

doGet_super :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
doGet_super object_ a1 a2 = (doGet_impl (javaCast object_ :: MagicalImageServlet)) a1 a2

doGet_impl :: MagicalImageServlet -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
doGet_impl this request response = do
        Control.Monad.void (MagicalImageServlet.processRequest this request response)
        pure ()


-- throws ServletException, IOException
doPost :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
doPost object_ a1 a2 = jmethod object_ "doPost" (\() -> (doPost_impl (javaCast object_ :: MagicalImageServlet))) () a1 a2

doPost_super :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
doPost_super object_ a1 a2 = (doPost_impl (javaCast object_ :: MagicalImageServlet)) a1 a2

doPost_impl :: MagicalImageServlet -> HttpServletRequest.HttpServletRequest -> HttpServletResponse.HttpServletResponse -> IO (())
doPost_impl this request response = do
        Control.Monad.void (MagicalImageServlet.processRequest this request response)
        pure ()


getServletInfo :: (JavaObjectClass this_) => this_ -> IO (String)
getServletInfo object_ = jmethod object_ "getServletInfo" (\() -> (getServletInfo_impl (javaCast object_ :: MagicalImageServlet))) ()

getServletInfo_super :: (JavaObjectClass this_) => this_ -> IO (String)
getServletInfo_super object_ = (getServletInfo_impl (javaCast object_ :: MagicalImageServlet))

getServletInfo_impl :: MagicalImageServlet -> IO (String)
getServletInfo_impl this = do
        jpure ("Serves Up Image From Local or Cloud")


