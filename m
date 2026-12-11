Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48065606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=oGvApjHs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ6mZt4h
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 9E59550369
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985877;
	bh=KsyHIpKdk+Tkl2Ukhbs565vxQQ+lOY7FACBdc+j9/Ms=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=oGvApjHsv4RMdvB/krY51ICxedmRXFPV/um2aay6ZvIZKh05ebAWuv1b4ZM5jLgHp
	 QvX5xBpjPYDjtabR0+Dr2E5pBLVFMNxBzUHFde3GfHgPgjoxcCPxqQcmESlHGUxjGo
	 NPaIAy0NY7a+wNwnb6jS/v7NCxIlb5zDO85QBXFfDxtOrrx7u3pBO9xEi95sJ8flhs
	 WVYF55q0JPXghzBncNNBeNoLCAdsuN1NcvcL99+1npHZQ2Gm7YarM1jeEq0639ZwSP
	 rCAu/PhLUBhop0dZHmznUFQDmYaLSaZdf0KwFunHQkU4d/hD6UTv0FGdhbMgXR8k06
	 T0/eEZ3buaixg==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 4138D50369
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:42:42 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ6mZt4h;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB4EA62725;
	Fri, 11 Dec 2026 10:42:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439B01F00A04;
	Fri, 11 Dec 2026 10:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985761;
	bh=AFup84CKXk2XSe18wEvu1Eo2Ca+rDFaya+DZUrLnlnw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQ6mZt4hjKmAeLW7GV5M0mAXGRc2FVR8bufyppz5OFiRzwSC/DwLd6M6D3Ij97tX5
	 meZgMuFpc4v8k9QFqAdxvZ/Z+JvTNRfSYRjOWnOOfoPAUsM/5yOG9mnZ6wSIWwWJAR
	 hnWeg6RY54H6wzjp06VGRD33h9UwMJUfZjsqPIddMVU/vLa5ix72tdbFENpbAioKlj
	 o6D+1E7SjGWgzyR3Y2jgm1k0xt0SKKk8Jxiylu9KHe2HQi16DVAfNqtw6nKRr4cxD2
	 A+gdVJZ9clTdq+0GfQUU9j969zeLakxYRMzVaKfTZj6IAcm/QhBkY/KalCiybEnPk8
	 MIit31CyAkKSA==
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 05/10] tee: qcomtee: Release callback input object references on early invoke validation errors
Date: Fri, 11 Dec 2026 10:40:34 +0000
Message-ID: <20261211104200.3403178-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.20 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	NEURAL_HAM(-0.00)[-0.999];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 4138D50369
X-Spamd-Bar: ------
Message-ID-Hash: 5ZUBAAK2ZOPIS6O5UYTC23WMDXSLBJS2
X-Message-ID-Hash: 5ZUBAAK2ZOPIS6O5UYTC23WMDXSLBJS2
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/5ZUBAAK2ZOPIS6O5UYTC23WMDXSLBJS2/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Lee Jones via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Lee Jones <lee@kernel.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Callers such as qcomtee_object_invoke() transfer ownership of QTEE
input object references in u to qcomtee_object_do_invoke(), relying on
it to release them via qcomtee_qtee_objects_put().  The three early
-EINVAL checks in qcomtee_object_do_invoke() return without calling
qcomtee_qtee_objects_put(u), leaking those references.

Call qcomtee_qtee_objects_put(u) on the early validation error paths
before returning -EINVAL.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-37b1a606-d2f0-411f-bc35-04267b8f4624
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/core.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 8567d2954a31..373cb4a3ba32 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -891,19 +891,23 @@ int qcomtee_object_do_invoke(struct qcomtee_object_invoke_ctx *oic,
 {
 	/* User can not set bits used by transport. */
 	if (op & ~QCOMTEE_MSG_OBJECT_OP_MASK)
-		return -EINVAL;
+		goto err_put;
 
 	/* User can only invoke QTEE hosted objects. */
 	if (typeof_qcomtee_object(object) != QCOMTEE_OBJECT_TYPE_TEE &&
 	    typeof_qcomtee_object(object) != QCOMTEE_OBJECT_TYPE_ROOT)
-		return -EINVAL;
+		goto err_put;
 
 	/* User cannot directly issue these operations to QTEE. */
 	if (op == QCOMTEE_MSG_OBJECT_OP_RELEASE ||
 	    op == QCOMTEE_MSG_OBJECT_OP_RETAIN)
-		return -EINVAL;
+		goto err_put;
 
 	return qcomtee_object_do_invoke_internal(oic, object, op, u, result);
+
+err_put:
+	qcomtee_qtee_objects_put(u);
+	return -EINVAL;
 }
 
 /**
-- 
2.56.1.987.g2ec0ab4260-goog

