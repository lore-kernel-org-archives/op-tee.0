Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE009606A330
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=k86Qapnt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XyVFclzL
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 51A7C4DA3B
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925267;
	bh=JU/XDxCavAAqY9i95faE84JLf6VfqYd0dl69/FGy8uU=;
	h=Date:In-Reply-To:References:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=k86QapntuE9YoY/bVHt1gwoD404K7wLiU/jFPRVSLFNAGNTH2+C8PDOtFviJgtAGk
	 42CxtIJvz2smK2xrWUbuK/A6BSMl98wXqrYI/6SoPRhjol49vK/Ey1LlbA03ekKdOB
	 GpS5S2KUJHf70MOnTRF5Y6emJzTqIZQTlaNgTq+1LPEhss1mBc3IPHI7No74IleAN/
	 g9urXd3i1kwZSUoRPn9CJbWNUAv4tPTYPi5MiQWRpqWwkJ9gz7LDhowhxz3Gg2437L
	 nnGC2hmC4ux366osCTJ7ufsul+isxyROnCQKujsqBaTpKdBf1y2seNBfIT7Bn8Ny1F
	 MhfmDAdaFokeA==
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 8A9F244E0B
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:28 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XyVFclzL;
	dkim-atps=neutral
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1be418c4so536915e9.3
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925147; x=1797529947; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=XyVFclzLMRXgr098Py/+SJX2ArY/nX+n0AWcfv3bHfisZ4nIh//cx0Kn+958BIAi1G
         ToEGINPk/bKR6eu12iA+OWcKN39kJLoAXj9s04GCnbRJyKA31TshXcy6lwLIQ803xuUZ
         howNJyry4i3MLyahK+VH8jRiLy2JlD9pieMDIlIOLD/Wjo87eN/2V8885/Lae2Z8GZLa
         qEpIAJon8QLjApKeN19BhCa8IV0JP5VYt8CtOsR2j1s5P9LYtU5ifpwnAVgc5rz9d+dd
         J3WzxcfmiDY9RmWIyzv9QskfrBo/ox0gtaxW829ImmYUQ6cfb2dPIdLkIA6a728QqnHA
         e7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925147; x=1797529947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=TEV7s7m2IoAkzX2kLjXOiUrw/N/xJGvogMpeBH2hnGLAgoqZx5OL+5gxyY7lQcwImX
         IZFZbEG7DRDTexbEIxbbAbJXunJtPN8zB0ZVmY6ga/IHMKXlXu02iiKHNN51wVA0apdG
         Uyig1v6pcsea5IbiAngYCiBhFxwo97QLQ/B2xBV3IQVkcGXqZuOb/0tyC/JGm+gDXxqm
         8SsNJyyECbMIQbMw46T7iKqthfKzmJ8un8Bwql0p1pPZ0h46fUzbfGtLOU1VVsJNhmHy
         QcoLSoTFfY/gkJW2k4yV1vuaJ/GKXLyaWDVK2jw1cfqWEJNeQBvAOY1aN8SQXDovik0F
         Essw==
X-Forwarded-Encrypted: i=1; AL+hErG4sw2D7uO3ZVLvm9BpxiSsHVfsQMCu+q1fcIYPmfADbGjnFBICR/TfSzrecP1GrkLL1+Q7sLY=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9fH8MXIbzx/C9N36uIRdo58FcFbkVuxgqqsTTHdqZraALzqGgz
	u0xYsGMWL/dTnWYAuz7bmPercgEDnxpFSCpiRwRsHn2JJB2+P8IMSFdmHjnp0CLdT5iZPlxMlXu
	1Q75udihCCDu76NQjAZdetg==
X-Received: from wmbc19.prod.google.com ([2002:a7b:c013:0:b0:4a1:f1e1:c6d6])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:354b:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc27a4e4c5mr1805045e9.29.1796925147338;
 Thu, 10 Dec 2026 09:52:27 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:04 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-5-vdonnefort@google.com>
Subject: [PATCH v4 4/9] dt-bindings: reserved-memory: Add lendable-dma-pool
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-0.64 / 15.00];
	BAYES_HAM(-2.94)[99.73%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	MV_CASE(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	FORGED_SENDER(0.30)[vdonnefort@google.com,32-yaawokbnqnvgffwxgjlyggydw.ugegh-lwwdaklk.ljmklwvxajeosjw.gjy@flex--vdonnefort.bounces.google.com];
	R_DKIM_ALLOW(-0.20)[google.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17:c];
	MIME_GOOD(-0.10)[text/plain];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[25];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[google.com:+];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,32-yaawokbnqnvgffwxgjlyggydw.ugegh-lwwdaklk.ljmklwvxajeosjw.gjy@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.72:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.72:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 8A9F244E0B
X-Spamd-Bar: /
Message-ID-Hash: SUD33BXSOHDF5I2YJH47HV3NM2O4XCSO
X-Message-ID-Hash: SUD33BXSOHDF5I2YJH47HV3NM2O4XCSO
X-MailFrom: 32-YaawoKBnQnVgffWXgjlYggYdW.Ugegh-lWWdaklk.ljmklWVXajeoSjW.gjY@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/SUD33BXSOHDF5I2YJH47HV3NM2O4XCSO/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Vincent Donnefort via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Vincent Donnefort <vdonnefort@google.com>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add bindings for the "lendable-dma-pool" reserved-memory CMA pool, used
to dynamically unmap pages from the kernel direct map before lending
them to a secure world.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../reserved-memory/lendable-dma-pool.yaml    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml

diff --git a/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
new file mode 100644
index 000000000000..6c9aef45eff2
--- /dev/null
+++ b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reserved-memory/lendable-dma-pool.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: /reserved-memory Lendable DMA Pool
+
+maintainers:
+  - Vincent Donnefort <vdonnefort@google.com>
+
+description: |
+  This indicates a region of memory meant to be used as a pool of DMA buffers
+  that can be dynamically unmapped from the kernel direct map (e.g. before
+  lending to a secure world such as via Arm FF-A).
+
+  On architectures where the direct map cannot be arbitrarily modified at
+  runtime (such as arm64 without rodata=on), the operating system ensures this
+  pool is mapped using last-level (PTE) page table entries.
+
+  The reusable property must be set, and no-map must not be set.
+
+allOf:
+  - $ref: reserved-memory.yaml
+
+properties:
+  compatible:
+    const: lendable-dma-pool
+
+  linux,cma-default:
+    type: boolean
+    description: >
+      If this property is present, then Linux will use the region for
+      the default pool of the contiguous memory allocator.
+
+  no-map: false
+
+required:
+  - compatible
+  - reusable
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        linux,cma {
+            compatible = "lendable-dma-pool";
+            reusable;
+            size = <0x4000000>;
+            alignment = <0x200000>;
+            linux,cma-default;
+        };
+    };
-- 
2.56.1.987.g2ec0ab4260-goog

