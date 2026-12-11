Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC38606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=ZYbdiGzw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3sb8Zcz
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id D2D9A50373
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985760;
	bh=vTJpKfzc8u5calNw/ckXbGd2Q6906tfAosYuhgiyPmU=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=ZYbdiGzwiPjeMnKDJCpMO2+xhuQ9BsjLacUmUdyBV23sf4bj+7hI35M58SRRjopRJ
	 4v03/zdNwXjUB6gjmAdne0xNlIs8W3H+IBl3FgPPYu3JPg9knuNEuRtgtnYIUQPcHn
	 p71K/q5tYrRUEYxn/gHM5IfbOVFBJYD9XCek/eb4sfzRj5N28Fe/eSo197BOi6phHQ
	 0Mb71VYea58eu17vK+0+YWhZznR8eQw4ht4YrMcuRb/ws5mlYcAOu667cVu8wQYNDc
	 jeBoZLDtBeMkkFMMUDT8ENhF3KwVyNFXKTNbjULyIRfF+ZqaQ+qkgaMWOmavfsuCKN
	 XadeJPLFVpt/w==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 136CE45522
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:42:13 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3sb8Zcz;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CAAD960CA0;
	Fri, 11 Dec 2026 10:42:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2298E1F00A04;
	Fri, 11 Dec 2026 10:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985732;
	bh=G6xptJcP2TJgpP7hyiUgKOO+K1xpAlBaKPYZgMa32U8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m3sb8ZcziMH3Lm25PgxOUzenEuFq35J0UdX5VY4AhB1HQ7eulnkIaRzInkJichYWO
	 y13uBA7ZGSUDG0JMKwv26zbudH7sRQ4pVujYtE6mAziGEOOJIV+W0CaeIHZX6cq4l6
	 fzs19nHeh3fJ6NkFIjCwvdyH93s57TPRFh5HgDt/dsL8gOXyKKQK5Q9vqILL0KUu4D
	 J0fkImrFD6jPbZxRS9FLEC/eMuiDdF+ldIs7VQwVlCQRRI6f/rdESgyN5akjMKYQDU
	 e2AyHEfWAM4+5zkqGYGwkMhsVgs4yEg/yDdmq6BF81raWlM+ORlvdL2L/glGAW+c2R
	 VUdwWLvv8Po2A==
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 01/10] tee: qcomtee: Validate all parameters for TEE_OBJREF_NULL credentials
Date: Fri, 11 Dec 2026 10:40:30 +0000
Message-ID: <20261211104200.3403178-2-lee@kernel.org>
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
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	ARC_NA(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 136CE45522
X-Spamd-Bar: ------
Message-ID-Hash: PUGFXTPHCLQSDXCXTXH27CMHVFCPVGMO
X-Message-ID-Hash: PUGFXTPHCLQSDXCXTXH27CMHVFCPVGMO
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/PUGFXTPHCLQSDXCXTXH27CMHVFCPVGMO/>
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

qcomtee_root_object_check() only rejects TEE_OBJREF_NULL on
QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS when num_params == 2 and the input
and output object references appear in params[0] and params[1]
respectively.  Because qcomtee_prepare_msg() groups parameters by type
regardless of slot order, user space can bypass the check by reordering
the parameters or appending an extra parameter and register as a
privileged QTEE client.

Scan all num_params entries and reject any input object reference with
id == TEE_OBJREF_NULL.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-c6fcee36-b47f-4110-a829-00e9a88dbc17
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/call.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index 4a597eeaf174..c891226fb626 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -372,10 +372,11 @@ static int qcomtee_root_object_check(u32 op, struct tee_param *params,
 	 * credential object represents a privileged client for QTEE and
 	 * is used by the kernel only.
 	 */
-	if (op == QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS && num_params == 2) {
-		if (params[0].attr == TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_INPUT &&
-		    params[1].attr == TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_OUTPUT) {
-			if (params[0].u.objref.id == TEE_OBJREF_NULL)
+	if (op == QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS) {
+		for (int i = 0; i < num_params; i++) {
+			if (params[i].attr ==
+			    TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_INPUT &&
+			    params[i].u.objref.id == TEE_OBJREF_NULL)
 				return -EINVAL;
 		}
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

