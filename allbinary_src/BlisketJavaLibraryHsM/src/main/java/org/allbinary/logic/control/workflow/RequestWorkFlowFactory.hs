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
-- package org.allbinary.logic.control.workflow
module RequestWorkFlowFactory where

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
import qualified WorkFlowInterface -- same package or java.lang
import qualified WorkFlowData -- same package or java.lang
import qualified WorkFlowEntity -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified ServletConfig -- javax.servlet.ServletConfig
import qualified ServletContext -- javax.servlet.ServletContext
import qualified ServletRequest -- javax.servlet.ServletRequest
import qualified ServletResponse -- javax.servlet.ServletResponse
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified WorkFlowEntityFactory -- org.allbinary.data.tables.workflow.WorkFlowEntityFactory
import qualified WeblisketSession -- org.allbinary.logic.communication.http.request.session.WeblisketSession
import qualified AbPathData -- org.allbinary.logic.io.path.AbPathData
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException

default (Int, Int64, Double)

data RequestWorkFlowFactory = RequestWorkFlowFactory
    { header_ :: JavaHeader
    }

instance JavaNull RequestWorkFlowFactory where
    javaNull = javaNullRecord "RequestWorkFlowFactory"

instance JavaEquals RequestWorkFlowFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq RequestWorkFlowFactory where
    (==) = jrecordEquals

instance JavaObjectClass RequestWorkFlowFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.control.workflow.RequestWorkFlowFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO RequestWorkFlowFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = RequestWorkFlowFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: RequestWorkFlowFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO RequestWorkFlowFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: RequestWorkFlowFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception, LicensingException
getInstance_j4 :: ServletRequest.ServletRequest -> ServletResponse.ServletResponse -> ServletConfig.ServletConfig -> ServletContext.ServletContext -> IO (WorkFlowInterface.WorkFlowInterface)
getInstance_j4 request response servletConfig servletContext = do
        httpRequest <- jpure ((javaCast request :: HttpServletRequest.HttpServletRequest))
        requestCommand <- (HttpServletRequest.getPathInfo httpRequest)
        index <- jpure ((jstringIndexOf requestCommand (jget ((jio (AbPathData.getInstance))).sEPARATOR) 0))
        storeName <- jpure ((Prelude.take ((index) - (0)) (Prelude.drop (0) requestCommand)))
        requestName <- jpure ((Prelude.take (((Prelude.length requestCommand)) - (index)) (Prelude.drop (index) requestCommand)))
        (WorkFlowEntity.get_j2 ((jio (WorkFlowEntityFactory.create2 ((jio (WorkFlowEntityFactory.getInstance)))))) requestName storeName)


-- throws Exception, LicensingException
getInstance_j2 :: HashMap.HashMap -> PageContext.PageContext -> IO (WorkFlowInterface.WorkFlowInterface)
getInstance_j2 hashMap pageContext = do
        workFlowName <- jpure ((javaCast (jio (PageContext.getParameter ((jio (PageContext.getRequest pageContext))) (jget ((jio (WorkFlowData.getInstance))).nAME))) :: String))
        weblisketSession <- (WeblisketSession.new_2 hashMap pageContext)
        storeName <- (WeblisketSession.getStoreName weblisketSession)
        (WorkFlowEntity.get_j2 ((jio (WorkFlowEntityFactory.create2 ((jio (WorkFlowEntityFactory.getInstance)))))) workFlowName storeName)

-- The Java overloads of getInstance by their parameter count
class JArity_RequestWorkFlowFactory_getInstance f_ where
    getInstance :: f_
instance (a1 ~ (ServletRequest.ServletRequest), a2 ~ (ServletResponse.ServletResponse), a3 ~ (ServletConfig.ServletConfig), a4 ~ (ServletContext.ServletContext), r_ ~ (WorkFlowInterface.WorkFlowInterface)) => JArity_RequestWorkFlowFactory_getInstance (a1 -> a2 -> a3 -> a4 -> IO r_) where
    getInstance = getInstance_j4
instance (a1 ~ (HashMap.HashMap), a2 ~ (PageContext.PageContext), r_ ~ (WorkFlowInterface.WorkFlowInterface)) => JArity_RequestWorkFlowFactory_getInstance (a1 -> a2 -> IO r_) where
    getInstance = getInstance_j2


